import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('My profile')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Center(
            child: Column(
              children: [
                CircleAvatar(radius: 44, child: Icon(Icons.person, size: 48)),
                SizedBox(height: 12),
                Text('Aishwarya', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                Text('Flutter UI Explorer'),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: const Text('Dark mode'),
                  value: state.isDark,
                  onChanged: (value) => context.read<AppState>().setDarkMode(value),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.cloud_off_outlined),
                  title: const Text('Offline demo mode'),
                  subtitle: const Text('Shows the offline status indicator'),
                  value: state.isOfflineMode,
                  onChanged: (value) => context.read<AppState>().setOfflineMode(value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.favorite_outline),
                  title: const Text('Favorites'),
                  trailing: Text('${state.favoriteIds.length}'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.shopping_cart_outlined),
                  title: const Text('Cart items'),
                  trailing: Text('${state.cartIds.length}'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.storage_outlined),
                  title: const Text('Cached records'),
                  trailing: Text('${state.cachedItems.length}'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lock_outline),
              title: const Text('Sign out / clear session'),
              subtitle: const Text('Removes the locally stored access token'),
              onTap: () async {
                await context.read<AppState>().clearAccessToken();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Local session token cleared')),
                  );
                }
              },
            ),
          ),
          if (state.lastCacheUpdate != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                'Last local cache update: ${state.lastCacheUpdate}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
        ],
      ),
    );
  }
}
