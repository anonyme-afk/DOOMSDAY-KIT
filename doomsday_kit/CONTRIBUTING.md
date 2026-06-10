# Contributing to DOOMSDAY KIT

Thank you for your interest in contributing to DOOMSDAY KIT. This project aims to build a robust, completely offline knowledge and AI resource base for emergencies.

## How to Contribute

1. **Content Suggestions**: We are constantly looking for excellent, highly-compressed offline resources. Please open an issue with the `content-request` label if you know of an open-source, public domain, or openly licensed ZIM/HTML resource that would be valuable.
2. **Bug Reports**: If the app fails to resume a download, crashes during ZIM extraction, or fails background tasks, open a bug report.
3. **Pull Requests**:
   - Fork the repository.
   - Create a feature branch (`git checkout -b feature/your-feature-name`).
   - Write clear, robust, performant code. Keep in mind that this app runs silently in the background; battery and CPU efficiency are paramount.
   - Run lints before committing (`flutter analyze`).
   - Submit a PR with a comprehensive description of the changes.

## Development Setup

1. Make sure Flutter is installed.
2. Run `flutter pub get`.
3. Ensure platform-specific dependencies for iOS (Cocoapods) or Android (NDK/CMake if working on Kiwix/MediaPipe bindings) are installed.

## Code Style

- Use `flutter format`.
- Follow strict null safety.
- Favor Riverpod for state management.
- Keep UI separate from core logic. Use services in `lib/core` for any I/O or background operations.
