import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.itemId});
  final String itemId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final item = state.cachedItem(itemId) ??
        const {'title': 'Featured item', 'description': 'Cached details are not available.'};
    final title = item['title']?.toString() ?? 'Item details';
    return Scaffold(
      appBar: AppBar(title: const Text('Item details')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFFB8B9FF), Color(0xFF5556D8)],
              ),
            ),
            child: const Icon(Icons.lightbulb_rounded, size: 82, color: Colors.white),
          ),
          const SizedBox(height: 22),
          Text(title, style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 12),
          Text(
            item['description']?.toString() ?? item['subtitle']?.toString() ?? '',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: () => context.read<AppState>().toggleFavorite(itemId),
                icon: Icon(state.isFavorite(itemId)
                    ? Icons.favorite
                    : Icons.favorite_border),
                label: Text(state.isFavorite(itemId) ? 'Saved' : 'Save favorite'),
              ),
              FilledButton.icon(
                onPressed: () => context.read<AppState>().toggleCart(itemId),
                icon: Icon(state.isInCart(itemId)
                    ? Icons.remove_shopping_cart
                    : Icons.add_shopping_cart),
                label: Text(state.isInCart(itemId) ? 'Remove from cart' : 'Add to cart'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
