import 'package:flutter/material.dart';
import '../models/job_model.dart';
import '../storage/local_storage.dart';

class JobDetailScreen extends StatelessWidget {
  final JobModel job;
  const JobDetailScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(job.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(job.company, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Location: ${job.location}"),
            Text("Salary: \$${job.salary}"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                LocalStorage.saveJob(job.id.toString());
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Job Saved!")));
              },
              child: const Text("Apply / Save Job"),
            ),
          ],
        ),
      ),
    );
  }
}
