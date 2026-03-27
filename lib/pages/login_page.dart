part of '../main.dart';

class _LoginPage extends StatelessWidget {
  final bool loading;
  final AuthModelResponse? auth;
  final Failure? error;

  const _LoginPage({required this.loading, this.auth, this.error});

  @override
  Widget build(BuildContext context) {
    if (loading) return const _LoadingView();
    if (error != null) return _ErrorView(message: error!.message, code: error!.code);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(24),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Token recibido',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SelectableText(
                auth!.token,
                style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
