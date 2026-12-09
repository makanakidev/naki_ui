part of 'index.dart';

/// Default Naki 404 page.
///
/// Pass [action] to give visitors a way out, such as a link back home:
///
/// ```dart
/// PageNotFound(
///   errorTitle: '404',
///   action: Link(to: '/', child: const NakiText('Back to home')),
/// )
/// ```
class PageNotFound extends StatelessComponent {
  final String? errorTitle;
  final String? errorText;

  /// Shown below [errorText], centred: usually a button or link that
  /// leads back into the app. Nothing is shown when `null`.
  final Component? action;

  const PageNotFound({super.key, this.errorText, this.errorTitle, this.action});

  @override
  Component build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 15,
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox.height(Dim.px(30)),

          Heading(
            errorTitle ?? 'Page Not Found',
            style: const TextStyle(
              fontSize: Dim.px(40),
              textAlign: TextAlign.center,
            ),
          ),

          SubHeading(
            errorText ?? 'The page you are looking for does not exist.',
            style: TextStyle(
              fontSize: Dim.variable(
                Tokens.current.fontSize2xl.name,
                defaultValue: '20px',
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox.height(Dim.px(40)),

          ?action,
        ],
      ),
    );
  }
}
