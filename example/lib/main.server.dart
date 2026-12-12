import 'package:jaspr/server.dart';

import 'main.dart';
import 'main.server.options.dart';

void main() {
  // Define your application's base path if it will be deployed in a sub-path e.g. '/app'
  // In this example app, the base path comes from the BASE_PATH environment variable,
  // e.g. `jaspr build --dart-define=BASE_PATH=/app`. It is served from the root of
  // demo.nakiui.dev, so the GitHub Pages workflow leaves it at the default '/'.
  const basePath = String.fromEnvironment('BASE_PATH', defaultValue: '/');

  Jaspr.initializeApp(options: defaultServerOptions);

  runApp(
    // Wrap your application root component with Document and
    // pass the base path for SEO and sub-path support
    const Document(
      base: basePath,
      lang: null, // set to null in favor of NakiApp props
      charset: null,
      viewport: null,
      body: TodoApp(base: basePath),
    ),
  );
}
