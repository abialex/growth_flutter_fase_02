part of '../main.dart';

class _CartsPage extends StatelessWidget {
  final bool loading;
  final List<CartModelResponse>? carts;
  final Failure? error;

  const _CartsPage({required this.loading, this.carts, this.error});

  @override
  Widget build(BuildContext context) {
    if (loading) return const _LoadingView();
    if (error != null) return _ErrorView(message: error!.message, code: error!.code);

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: carts!.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (_, i) {
        final cart = carts![i];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Cart #${cart.id}',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    const Spacer(),
                    Text('User: ${cart.userId}', style: const TextStyle(color: Colors.grey)),
                  ],
                ),
                Text(
                  'Date: ${cart.date}',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const Divider(height: 16),
                ...cart.products.map(
                  (p) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Row(
                      children: [
                        Text('Product #${p.productId}'),
                        const Spacer(),
                        Text('qty: ${p.quantity}', style: const TextStyle(fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
