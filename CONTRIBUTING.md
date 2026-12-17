# Contributing to AIxPlayer

Thank you for your interest in contributing to **AIxPlayer**! Whether you are fixing a bug, adding tests, improving iOS/Desktop support, or proofreading translations, your help is appreciated.

## Getting Started

1. **Fork & Clone** the repository:
   ```bash
   git clone https://github.com/<your-username>/AIxPlayer.git
   cd AIxPlayer
   ```
2. **Install dependencies & generate code**:
   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   ```
3. **Run static analysis & tests** before and after your changes:
   ```bash
   flutter analyze
   flutter test --no-pub --concurrency=1
   ```
4. **Quick UI preview** (uses built-in demo data on desktop/web):
   ```bash
   flutter run -d chrome
   ```

## Finding Tasks

- Browse open [`good first issue`](https://github.com/youppos/AIxPlayer/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) or [`help wanted`](https://github.com/youppos/AIxPlayer/issues?q=is%3Aissue+is%3Aopen+label%3A%22help+wanted%22) issues.
- Comment on an issue before starting work so maintainers know it's being worked on.
- Read [AGENTS.md](AGENTS.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) to understand the project's architecture and conventions.

## Pull Request Guidelines

- Keep PRs focused and scoped to one feature or fix.
- Ensure `flutter analyze` passes with zero errors and `flutter test --no-pub --concurrency=1` passes.
- Use clear commit messages (e.g., `feat(...)`, `fix(...)`, `docs(...)`, `test(...)`).
- By submitting a Pull Request, you agree that your contributions will be licensed under the project's **GNU GPL v3.0** license.

---

# 参与贡献（中文指南）

欢迎为 **AIxPlayer** 提交 Issue 或 Pull Request！

1. **本地环境准备**：依次运行 `flutter pub get` 和 `dart run build_runner build --delete-conflicting-outputs`。
2. **代码检查与测试**：提交 PR 前请确保 `flutter analyze` 与 `flutter test --no-pub --concurrency=1` 全部通过。
3. **认领任务**：可以从 [`good first issue`](https://github.com/youppos/AIxPlayer/issues?q=is%3Aissue+is%3Aopen+label%3A%22good+first+issue%22) 中挑选感兴趣的小任务，在 Issue 下留言认领后再开发。
4. **开源协议**：所有提交的 PR 默认基于本项目的 **GNU GPL v3.0** 协议开源。
