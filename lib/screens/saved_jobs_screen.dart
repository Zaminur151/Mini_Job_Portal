import 'package:flutter/material.dart';
import '../storage/local_storage.dart';
import '../models/job_model.dart';
import '../services/api_service.dart';
import 'job_details_screen.dart';

class SavedJobsScreen extends StatefulWidget {
  const SavedJobsScreen({super.key});

  @override
  State<SavedJobsScreen> createState() => _SavedJobsScreenState();
}

class _SavedJobsScreenState extends State<SavedJobsScreen> {
  late Future<List<JobModel>> _savedJobsFuture;

  @override
  void initState() {
    super.initState();
    _savedJobsFuture = _fetchSavedJobs();
  }

  Future<List<JobModel>> _fetchSavedJobs() async {
    final savedIds = LocalStorage.getSavedJobs();
    final allJobs = await ApiService.fetchJobs();


    final filtered = allJobs
        .where((job) => savedIds.contains(job.id.toString()))
        .toList();

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<JobModel>>(
        future: _savedJobsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text("Error loading saved jobs"));
          } else {
            final jobs = snapshot.data ?? [];
            if (jobs.isEmpty) {
              return const Center(child: Text("No saved jobs yet"));
            }

            return ListView.builder(
              itemCount: jobs.length,
              itemBuilder: (context, index) {
                final job = jobs[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: ListTile(
                    title: Text(job.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("${job.company} • ${job.location}"),
                    trailing: Text("\$${job.salary}"),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => JobDetailScreen(job: job)),
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
