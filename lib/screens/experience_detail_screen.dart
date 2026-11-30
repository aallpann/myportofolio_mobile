import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  final Experience experience;

  const ExperienceDetailScreen({super.key, required this.experience});

  String formatDate(DateTime? date) {
    if (date == null) return 'Not specified';
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Experience Detail')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (experience.thumbnail != null &&
                experience.thumbnail!.isNotEmpty)
              Image.network(
                experience.thumbnail!,
                width: double.infinity,
                height: 220,
                fit: BoxFit.cover,
                errorBuilder: (_, error, stackTrace) =>
                    const Text('Thumbnail unavailable'),
              ),
            const SizedBox(height: 16),
            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            _detail('ID', experience.id ?? '-'),
            _detail('Organization', experience.organization),
            _detail('Category', experience.category),
            _detail('Description', experience.description),
            _detail('Start Date', formatDate(experience.startedAt)),
            _detail('End Date', formatDate(experience.endedAt)),
            _detail('Ongoing', experience.isOngoing ? 'Yes' : 'No'),
            _detail('Star Count', experience.starCount.toString()),
            _detail('Is Starred', experience.isStarred ? 'Yes' : 'No'),
          ],
        ),
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value),
        ],
      ),
    );
  }
}
