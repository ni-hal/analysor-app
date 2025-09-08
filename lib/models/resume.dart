class Resume {
  final String id;
  final String fileName;
  final String filePath;
  final DateTime uploadDate;
  final ResumeAnalysis? analysis;

  Resume({
    required this.id,
    required this.fileName,
    required this.filePath,
    required this.uploadDate,
    this.analysis,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'fileName': fileName,
    'filePath': filePath,
    'uploadDate': uploadDate.toIso8601String(),
    'analysis': analysis?.toJson(),
  };

  factory Resume.fromJson(Map<String, dynamic> json) => Resume(
    id: json['id'],
    fileName: json['fileName'],
    filePath: json['filePath'],
    uploadDate: DateTime.parse(json['uploadDate']),
    analysis: json['analysis'] != null ? ResumeAnalysis.fromJson(json['analysis']) : null,
  );
}

class ResumeAnalysis {
  final int atsScore;
  final String summary;
  final List<String> strengths;
  final List<String> improvements;
  final Map<String, dynamic> details;

  ResumeAnalysis({
    required this.atsScore,
    required this.summary,
    required this.strengths,
    required this.improvements,
    required this.details,
  });

  Map<String, dynamic> toJson() => {
    'atsScore': atsScore,
    'summary': summary,
    'strengths': strengths,
    'improvements': improvements,
    'details': details,
  };

  factory ResumeAnalysis.fromJson(Map<String, dynamic> json) => ResumeAnalysis(
    atsScore: json['atsScore'],
    summary: json['summary'],
    strengths: List<String>.from(json['strengths']),
    improvements: List<String>.from(json['improvements']),
    details: json['details'],
  );
}