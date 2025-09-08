import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/resume_service.dart';
import '../models/resume.dart';
import '../widgets/score_circle.dart';
import '../widgets/analysis_section.dart';

class ResumeScreen extends StatefulWidget {
  final String id;

  const ResumeScreen({Key? key, required this.id}) : super(key: key);

  @override
  _ResumeScreenState createState() => _ResumeScreenState();
}

class _ResumeScreenState extends State<ResumeScreen> {
  final ResumeService _resumeService = ResumeService();
  Resume? _resume;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadResume();
  }

  Future<void> _loadResume() async {
    final resume = await _resumeService.getResumeById(widget.id);
    setState(() {
      _resume = resume;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (_resume == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Resume Not Found')),
        body: const Center(
          child: Text('Resume not found'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(_resume!.fileName),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            if (_resume!.analysis != null) ...[
              _buildScoreSection(),
              const SizedBox(height: 24),
              _buildSummarySection(),
              const SizedBox(height: 24),
              _buildStrengthsSection(),
              const SizedBox(height: 24),
              _buildImprovementsSection(),
              const SizedBox(height: 24),
              _buildDetailsSection(),
            ] else
              _buildNoAnalysisSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.description, size: 48, color: Colors.blue),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _resume!.fileName,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Uploaded: ${_formatDate(_resume!.uploadDate)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text(
              'ATS Score',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ScoreCircle(score: _resume!.analysis!.atsScore),
            const SizedBox(height: 16),
            Text(
              _getScoreDescription(_resume!.analysis!.atsScore),
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummarySection() {
    return AnalysisSection(
      title: 'Summary',
      icon: Icons.summarize,
      child: Text(_resume!.analysis!.summary),
    );
  }

  Widget _buildStrengthsSection() {
    return AnalysisSection(
      title: 'Strengths',
      icon: Icons.check_circle,
      child: Column(
        children: _resume!.analysis!.strengths
            .map((strength) => _buildListItem(strength, Colors.green))
            .toList(),
      ),
    );
  }

  Widget _buildImprovementsSection() {
    return AnalysisSection(
      title: 'Areas for Improvement',
      icon: Icons.lightbulb,
      child: Column(
        children: _resume!.analysis!.improvements
            .map((improvement) => _buildListItem(improvement, Colors.orange))
            .toList(),
      ),
    );
  }

  Widget _buildDetailsSection() {
    final details = _resume!.analysis!.details;
    return AnalysisSection(
      title: 'Details',
      icon: Icons.info,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (details['sections'] != null)
            _buildDetailItem('Sections', (details['sections'] as List).join(', ')),
          if (details['keywords'] != null)
            _buildDetailItem('Keywords', (details['keywords'] as List).join(', ')),
          if (details['formatting'] != null)
            _buildDetailItem('Formatting', details['formatting']),
          if (details['length'] != null)
            _buildDetailItem('Length', details['length']),
        ],
      ),
    );
  }

  Widget _buildNoAnalysisSection() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(Icons.analytics, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No analysis available',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'This resume has not been analyzed yet.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListItem(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.circle, size: 8, color: color),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  String _getScoreDescription(int score) {
    if (score >= 80) return 'Excellent! Your resume is highly optimized for ATS systems.';
    if (score >= 60) return 'Good! Your resume has strong ATS compatibility with room for improvement.';
    if (score >= 40) return 'Fair. Your resume needs optimization for better ATS performance.';
    return 'Poor. Your resume requires significant improvements for ATS compatibility.';
  }
}