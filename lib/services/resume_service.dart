import 'dart:convert';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/resume.dart';

class ResumeService {
  static const String _resumesKey = 'resumes';

  Future<List<Resume>> getResumes() async {
    final prefs = await SharedPreferences.getInstance();
    final resumesJson = prefs.getStringList(_resumesKey) ?? [];
    return resumesJson.map((json) => Resume.fromJson(jsonDecode(json))).toList();
  }

  Future<void> saveResume(Resume resume) async {
    final resumes = await getResumes();
    resumes.add(resume);
    await _saveResumes(resumes);
  }

  Future<void> updateResume(Resume resume) async {
    final resumes = await getResumes();
    final index = resumes.indexWhere((r) => r.id == resume.id);
    if (index != -1) {
      resumes[index] = resume;
      await _saveResumes(resumes);
    }
  }

  Future<void> deleteResume(String id) async {
    final resumes = await getResumes();
    resumes.removeWhere((r) => r.id == id);
    await _saveResumes(resumes);
  }

  Future<Resume?> getResumeById(String id) async {
    final resumes = await getResumes();
    try {
      return resumes.firstWhere((r) => r.id == id);
    } catch (e) {
      return null;
    }
  }

  Future<ResumeAnalysis> analyzeResume(File file) async {
    // Simulate AI analysis
    await Future.delayed(const Duration(seconds: 3));
    
    final random = DateTime.now().millisecondsSinceEpoch % 100;
    final score = 60 + (random % 40);
    
    return ResumeAnalysis(
      atsScore: score,
      summary: 'This resume shows strong technical skills and relevant experience. The format is clean and ATS-friendly.',
      strengths: [
        'Clear professional summary',
        'Relevant technical skills',
        'Quantified achievements',
        'Clean formatting',
      ],
      improvements: [
        'Add more specific metrics',
        'Include relevant keywords',
        'Optimize section ordering',
        'Enhance action verbs',
      ],
      details: {
        'sections': ['Contact', 'Summary', 'Experience', 'Skills', 'Education'],
        'keywords': ['Flutter', 'Dart', 'Mobile Development', 'API Integration'],
        'formatting': 'Good',
        'length': '2 pages',
      },
    );
  }

  Future<void> _saveResumes(List<Resume> resumes) async {
    final prefs = await SharedPreferences.getInstance();
    final resumesJson = resumes.map((r) => jsonEncode(r.toJson())).toList();
    await prefs.setStringList(_resumesKey, resumesJson);
  }
}