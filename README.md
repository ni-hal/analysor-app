# Resume Analyzer

A Flutter application for analyzing resumes using AI to provide ATS (Applicant Tracking System) scores and improvement suggestions.

## Features

- **User Authentication**: Login and registration system
- **Resume Upload**: Support for PDF, DOC, and DOCX files
- **AI Analysis**: Automated resume analysis with ATS scoring
- **Detailed Feedback**: Strengths, improvements, and detailed insights
- **Resume Management**: View, manage, and delete uploaded resumes

## Getting Started

### Prerequisites

- Flutter SDK (>=3.10.0)
- Dart SDK (>=3.0.0)
- Android Studio or VS Code with Flutter extensions

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd resume-analysor
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── resume.dart          # Resume data models
├── services/
│   ├── auth_service.dart    # Authentication service
│   └── resume_service.dart  # Resume management service
├── screens/
│   ├── home_screen.dart     # Home screen with resume list
│   ├── auth_screen.dart     # Login/registration screen
│   ├── upload_screen.dart   # Resume upload screen
│   └── resume_screen.dart   # Resume details and analysis
└── widgets/
    ├── resume_card.dart     # Resume list item widget
    ├── score_circle.dart    # Animated score display
    └── analysis_section.dart # Analysis content sections
```

## Dependencies

- `go_router`: Navigation and routing
- `provider`: State management
- `file_picker`: File selection
- `shared_preferences`: Local data storage
- `http`: API communication
- `pdf`: PDF processing
- `flutter_svg`: SVG support

## Usage

1. **Authentication**: Create an account or login
2. **Upload Resume**: Select and upload your resume file
3. **Analysis**: Wait for AI analysis to complete
4. **Review Results**: View ATS score and detailed feedback
5. **Manage Resumes**: Access all uploaded resumes from home screen

## License

This project is licensed under the MIT License.