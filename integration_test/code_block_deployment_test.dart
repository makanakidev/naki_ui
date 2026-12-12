@TestOn('vm')
@Timeout(Duration(minutes: 2))
library;

import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as path;
import 'package:test/test.dart';

const _prefix = '/codeblock-check/';

/// Serves the built example with route fallback and strict static asset lookup.
///
/// A missing stylesheet must return 404, never the fallback HTML document.
class _DeploymentServer {
  final Directory root;
  final String fixture;
  final List<({String url, int status, String type})> requests = [];

  late final HttpServer _server;

  _DeploymentServer(this.root, this.fixture);

  Uri get origin => Uri.parse('http://127.0.0.1:${_server.port}');

  Future<void> start() async {
    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server.listen(_serve);
  }

  Future<void> close() => _server.close(force: true);

  /// Adds only the test fixture to HTML; CSS and JS are served from the build.
  Future<void> _serve(HttpRequest request) async {
    final url = request.uri.path;
    var status = HttpStatus.ok;
    var type = 'text/plain';
    File? file;

    if (!url.startsWith(_prefix)) {
      status = HttpStatus.notFound;
    } else {
      final relative = url.substring(_prefix.length);
      final target = path.normalize(path.join(root.path, relative));

      if (!path.isWithin(root.path, target) && target != root.path) {
        status = HttpStatus.forbidden;
      } else {
        file = File(target);

        if (!file.existsSync()) {
          if (path.extension(relative).isEmpty) {
            file = File(path.join(root.path, 'index.html'));
          } else {
            status = HttpStatus.notFound;
          }
        }
      }
    }

    if (status == HttpStatus.ok) {
      type = switch (path.extension(file!.path)) {
        '.html' => 'text/html',
        '.css' => 'text/css',
        '.js' => 'text/javascript',
        '.json' => 'application/json',
        '.png' => 'image/png',
        '.jpg' => 'image/jpeg',
        '.svg' => 'image/svg+xml',
        '.woff2' => 'font/woff2',
        _ => 'application/octet-stream',
      };
    }

    requests.add((url: url, status: status, type: type));
    request.response.statusCode = status;
    request.response.headers.set(
      HttpHeaders.contentTypeHeader,
      type.startsWith('text/') ? '$type; charset=utf-8' : type,
    );
    request.response.headers.set(HttpHeaders.cacheControlHeader, 'no-store');

    if (status != HttpStatus.ok) {
      request.response.write('Not found');
    } else if (type == 'text/html') {
      final html = file!.readAsStringSync();
      request.response.add(
        utf8.encode(
          html.replaceFirst('<head>', '<head><script>$fixture</script>'),
        ),
      );
    } else {
      request.response.add(file!.readAsBytesSync());
    }

    await request.response.close();
  }
}

/// Runs installed Chrome with an isolated profile and bounded execution time.
///
/// CHROME_EXECUTABLE uses the same override as the package's browser tests.
Future<Map<String, dynamic>> _inspect(Uri url) async {
  final executable =
      Platform.environment['CHROME_EXECUTABLE'] ??
      (Platform.isMacOS
          ? '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
          : 'google-chrome');
  final profile = Directory.systemTemp.createTempSync('naki-deployment-');
  Process? browser;

  try {
    browser = await Process.start(executable, [
      '--headless=new',
      '--disable-gpu',
      '--no-first-run',
      if (Platform.environment['CI'] == 'true') '--no-sandbox',
      '--user-data-dir=${profile.path}',
      '--dump-dom',
      '--virtual-time-budget=15000',
      url.toString(),
    ]);

    final output = browser.stdout.transform(utf8.decoder).join();
    final errors = browser.stderr.transform(utf8.decoder).join();
    final exitCode = await browser.exitCode.timeout(
      const Duration(seconds: 60),
    );

    final html = await output;
    final stderr = await errors;

    expect(exitCode, 0, reason: stderr);

    final report = RegExp(
      r'<script id="codeblock-deployment-result" type="application/json">(.*?)</script>',
      dotAll: true,
    ).firstMatch(html);

    expect(
      report,
      isNotNull,
      reason: 'Chrome did not finish the deployment check at $url.\n$stderr',
    );

    return jsonDecode(report!.group(1)!) as Map<String, dynamic>;
  } finally {
    if (browser != null) {
      browser.kill();
      await browser.exitCode;
    }

    // Chrome helpers can briefly retain files after the main process exits.
    for (var attempt = 0; profile.existsSync(); attempt++) {
      try {
        profile.deleteSync(recursive: true);
      } on FileSystemException {
        if (attempt == 9) rethrow;
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
    }
  }
}

void main() {
  final root = Directory(path.absolute('example/build/jaspr'));
  late _DeploymentServer server;
  var started = false;

  setUpAll(() async {
    final index = File(path.join(root.path, 'index.html'));

    expect(
      index.existsSync(),
      isTrue,
      reason:
          'Build example/ with jaspr build '
          '--dart-define=BASE_PATH=$_prefix before running this suite.',
    );

    expect(
      index.readAsStringSync(),
      contains('<base href="$_prefix"'),
      reason: 'The example must be built with BASE_PATH=$_prefix.',
    );

    final rendered = index.readAsStringSync();
    final region = RegExp(
      r'<style id="naki-styles"[^>]*>(.*?)</style>',
      dotAll: true,
    ).firstMatch(rendered);
    final mainCss = File(path.join(root.path, 'main.css')).readAsStringSync();

    expect(
      region,
      isNotNull,
      reason: 'SSR must emit the component style region.',
    );

    final componentCss = region!.group(1)!.trim();
    expect(
      componentCss,
      isNot(contains('\n')),
      reason:
          'Generated HTML must compact custom rules as well as Jaspr rules.',
    );
    expect(componentCss, contains('@property --naki-opacity{'));
    expect(componentCss, contains('@starting-style{'));
    expect(
      componentCss,
      contains(
        '@container scroll-state(scrollable: inline-start) '
        '{naki-table > span::before{',
      ),
    );

    for (final component in ['button', 'icon', 'row', 'column', 'spinner']) {
      final selector = RegExp(
        r'(^|[{}])\s*\.naki-' + component + r'(?=[\s:\[.#>{])',
      );

      expect(
        selector.hasMatch(componentCss),
        isTrue,
        reason: '$component styles must be present before hydration.',
      );
      expect(
        selector.hasMatch(mainCss),
        isFalse,
        reason: '$component pilot styles must not be duplicated in main.css.',
      );
    }

    // Migrated families belong to mounted consumers, even when their libraries
    // are imported by the app. Retained shell/navigation rules remain global.
    for (final name in [
      '.naki-codeblock',
      '.naki-text',
      '.naki-input',
      'naki-checkbox',
      '.naki-card',
      'naki-container',
      '.naki-listview',
      '.naki-gridview',
      '.naki-opacity',
      '.naki-transform',
      '.naki-dialog',
      '.naki-tooltip',
      '.naki-sidebar',
    ]) {
      expect(
        RegExp(
          r'(^|[{}])\s*' + RegExp.escape(name) + r'(?=[\s:\[.#>{])',
        ).hasMatch(mainCss),
        isFalse,
        reason: '$name must be collected at runtime, not emitted in main.css.',
      );
    }

    final fixture = File(
      'integration_test/fixtures/code_block_deployment.js',
    ).readAsStringSync();

    server = _DeploymentServer(root, fixture);
    await server.start();
    started = true;
  });

  tearDownAll(() async {
    if (started) await server.close();
  });

  for (final route in [
    _prefix,
    '${_prefix}docs/examples/code',
    '${_prefix}docs/examples/code/',
  ]) {
    test('CodeBlock assets load after a direct visit to $route', () async {
      final start = server.requests.length;
      final report = await _inspect(server.origin.resolve(route));

      expect(report['passed'], isTrue, reason: jsonEncode(report));
      expect(report['base'], server.origin.resolve(_prefix).toString());

      const scriptAsset =
          '${_prefix}packages/naki_ui/src/styles/'
          'code_block/hljs.min.js';
      final scriptRequests = server.requests
          .skip(start)
          .where(
            (request) => request.url == scriptAsset,
          );

      expect(scriptRequests, hasLength(1));
      expect(scriptRequests.single.status, HttpStatus.ok);
      expect(scriptRequests.single.type, 'text/javascript');
      expect(
        report['highlighterScripts'],
        [server.origin.resolve(scriptAsset).toString()],
      );

      final links = report['paletteLinks'] as List<dynamic>;

      for (final mode in ['light', 'dark']) {
        final asset =
            '${_prefix}packages/naki_ui/src/styles/'
            'code_block/github-$mode.min.css';

        final matches = server.requests
            .skip(start)
            .where(
              (request) => request.url == asset,
            );

        expect(matches, isNotEmpty, reason: 'No request for $asset');
        expect(matches.every((request) => request.status == 200), isTrue);
        expect(matches.every((request) => request.type == 'text/css'), isTrue);
        expect(
          links.where((dynamic link) => link['mode'] == mode).single['href'],
          server.origin.resolve(asset).toString(),
        );
      }
    });
  }

  for (final extension in ['css', 'js']) {
    test(
      'missing $extension returns 404 instead of the app document',
      () async {
        final client = HttpClient();

        try {
          final request = await client.getUrl(
            server.origin.resolve(
              '${_prefix}packages/naki_ui/missing.$extension',
            ),
          );

          final response = await request.close();
          final body = await response.transform(utf8.decoder).join();

          expect(response.statusCode, HttpStatus.notFound);
          expect(body, isNot(contains('<html')));
        } finally {
          client.close(force: true);
        }
      },
    );
  }
}
