import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/resume_service.dart';
import '../models/resume.dart';
import '../widgets/resume_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ResumeService _resumeService = ResumeService();
  List<Resume> _resumes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadResumes();
  }

  Future<void> _loadResumes() async {
    final resumes = await _resumeService.getResumes();
    setState(() {
      _resumes = resumes;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    
    if (!authService.isAuthenticated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.go('/auth');
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resume Analyzer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.logout();
              context.go('/auth');
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _resumes.isEmpty
              ? _buildEmptyState()
              : _buildResumeList(),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go('/upload'),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.description, size: 80, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No resumes uploaded yet',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Upload your first resume to get started',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[500],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => context.go('/upload'),
            icon: const Icon(Icons.upload_file),
            label: const Text('Upload Resume'),
          ),
        ],
      ),
    );
  }

  Widget _buildResumeList() {
    return RefreshIndicator(
      onRefresh: _loadResumes,
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _resumes.length,
        itemBuilder: (context, index) {
          final resume = _resumes[index];
          return ResumeCard(
            resume: resume,
            onTap: () => context.go('/resume/${resume.id}'),
            onDelete: () => _deleteResume(resume.id),
          );
        },
      ),
    );
  }

  Future<void> _deleteResume(String id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Resume'),
        content: const Text('Are you sure you want to delete this resume?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _resumeService.deleteResume(id);
      _loadResumes();
    }
  }
}