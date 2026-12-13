import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data.dart';
import '../dialog.dart';

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context) {
    final course = courses.where((c) => c.id == id).firstOrNull;
    return Scaffold(
      appBar: AppBar(title: Text(course?.code ?? 'Courses')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(course?.title ?? 'Course not found',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),
              if (course == null)
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: const Text('Back to courses'),
                )
              else
                FilledButton(
                  onPressed: () async {
                    final ok = await confirm(context, 'Enroll?',
                        'Enroll in ${course.code}?', 'Enroll');
                    if (!ok || !context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                        content: Text('Enrolled in ${course.code}')));
                  },
                  child: const Text('Enroll'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}