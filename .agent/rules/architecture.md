# Project Rules: AIxPlayer

## 1. Core Principles
- **Offline-First & Privacy-First**: Never add telemetry, analytics, ads, or unrequested network calls. AI features (Phase 2) must default to user-configured local/LAN OpenAI-compatible endpoints (Ollama, LM Studio, vLLM) so private media never leaves the local network.
- **Cross-Platform (Android / iOS / Tablet)**: Avoid Android-only assumptions in shared UI or domain logic. Platform-specific file picking, permissions, or native bridges must sit behind abstract interfaces in `lib/core/`.
- **Responsive Design**: All top-level views must adapt between compact (phone) and expanded (tablet/desktop) layouts using `ResponsiveLayout` breakpoints.

## 2. Directory Structure (Feature-First)
- `lib/core/`: Shared domain models, abstract data source/repository interfaces, responsive layout helpers, and utilities.
- `lib/features/`: Self-contained feature modules (`feed/`, `library/`, `player/`, `settings/`). Features should depend on `lib/core/` interfaces, not directly on other features' internal implementations.

## 3. Coding & Quality Standards
- Keep functions and widgets small and single-purpose.
- Document every public class and interface with concise Dartdoc (`///`).
- Every new repository, data source, or core state logic must include unit/widget tests in `test/`.
- Always run `flutter analyze` and `flutter test` after making changes.
