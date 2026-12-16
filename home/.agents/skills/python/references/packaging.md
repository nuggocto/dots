# Python packaging and tooling

## Packaging and dependencies

- Use `pyproject.toml` for modern projects. For distributable projects, declare `[build-system]`; use standard `[project]` metadata when supported by the selected backend.
- Put published runtime requirements in `[project.dependencies]`, published feature extras in `[project.optional-dependencies]`, and non-published development requirements in `[dependency-groups]`. Dependency groups are not distribution metadata.
- Do not invoke `setup.py` directly for install, develop, test, build, or upload operations.
- Libraries should declare constraints they actually support, keep a reproducible CI baseline, and also test a fresh resolution of the allowed range. Add upper bounds only for known incompatibilities. Applications should commit reviewed lock data for each deployment environment, including selected extras and dependency groups.
- Do not add an upper `requires-python` bound merely because a future release is untested. Pin the actual application/deployment interpreter separately.
- Build sdist and wheel artifacts through a PEP 517 frontend and test installation from those artifacts in clean environments.
- Validate metadata and artifact contents before publishing. Prefer trusted CI publishing over long-lived upload credentials.
- Use an SPDX expression in `[project].license` and declare `[project].license-files`; do not use the license table or license classifiers.
- Preserve the repository's package manager and lockfile policy during maintenance. For a requested migration to uv, reproduce the required environments and deployment artifacts before removing superseded configuration and lockfiles.

## Toolchain and quality

- For new projects, prefer uv, Ruff, ty, and pytest. For libraries that publish types, check compatibility with the type checker their users run.
- Preserve existing tooling and its configured checks unless migration is requested. Do not replace another checker or remove its diagnostics merely to adopt the preferred stack.
- Pin quality tools and the environment manager through dependency groups, the lockfile, CI actions, or toolchain metadata, and run the same versions with the same invocation locally and in CI.
- When using Ruff, keep rule selection explicit and version-locked; do not enable every rule blindly.
- Use `pre-commit` only when the team enforces it consistently; ensure hooks match CI versions and do not replace CI checks.
- Each tool in the pipeline must justify its maintenance and review cost.
