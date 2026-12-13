import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data.dart';
import '../dialog.dart';

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  static const _titles = ['Courses', 'Search', 'Profile'];
  int _index = 0;

  Future<void> _signOut() async {
    final ok = await confirm(context, 'Sign out?',
        'You will return to the sign-up screen.', 'Sign out');
    if (!ok || !mounted) return;
    signedUpName = '';
    context.go('/signup');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: IndexedStack(
        index: _index,
        children: [
          ListView.builder(
            itemCount: courses.length,
            itemBuilder: (context, i) {
              final course = courses[i];
              return ListTile(
                title: Text(course.title),
                subtitle: Text(course.code),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push('/courses/${course.id}'),
              );
            },
          ),
          const Center(child: Text('Search is coming soon')),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(signedUpName.isEmpty ? 'Guest' : signedUpName,
                    style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 16),
                OutlinedButton(
                    onPressed: _signOut, child: const Text('Sign out')),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.book), label: 'Courses'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}