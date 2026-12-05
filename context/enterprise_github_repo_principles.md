# Enterprise Application GitHub Repository — Global Best-Practice Principles

> **Purpose:** A universal, reusable engineering standard for structuring, documenting, securing, testing, and shipping production-grade application repositories on GitHub (inspired by practices proven in [`Remote-trackpad-app`](https://github.com/AgrShubham/Remote-trackpad-app) and [`kioskdrop-enterprise`](https://github.com/AgrShubham/kioskdrop-enterprise)).

---

## 1. Repository Structure & Hygiene
- **Predictable Top-Level Layout:** Organize multi-component systems into clear, self-contained directories (e.g., `apps/` or `mobile/`, `server/` or `api/`, `docs/`, `assets/`, `scripts/`), keeping root clutter minimal.
- **Standard Governance & Legal Files:** Include `README.md`, `LICENSE`, `CHANGELOG.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SUPPORT.md`, `SECURITY.md`, `NOTICE.md` (third-party attributions), and `PRIVACY_POLICY.md` (when handling user/device data) at the repository root.
- **`.github/` Community & Maintainer Infrastructure:** Configure `.github/ISSUE_TEMPLATE/` (bug report & feature request forms), `.github/PULL_REQUEST_TEMPLATE.md`, `.github/CODEOWNERS`, and `.github/dependabot.yml` to standardize contributions and review ownership.
- **Strict `.gitignore` & Lockfile Hygiene:** Never commit `node_modules/`, build artifacts (`dist/`, `build/`, `.next/`), local `.env` files, IDE caches, or signing keystores—while always committing deterministic lockfiles (`package-lock.json`, `Cargo.lock`, `go.sum`, `pubspec.lock`).
- **Asset Organization:** Store screenshots, diagrams, and release media in a dedicated `assets/` directory with consistent naming (e.g., `01_dashboard.png`, `02_trackpad.png`) rather than scattering binaries across source folders.

---

## 2. Documentation & Spec-Driven Engineering
- **Executive `README.md`:** A strong repo README should answer *what it does, how it looks, how it works, and how to run it* in under 60 seconds:
  - Concise value proposition + live demo / release badges.
  - Real product screenshots or architecture diagrams (Mermaid flowcharts / sequence diagrams) instead of walls of text.
  - **Two-Track Quick Start:** *Option A* for end users (1-click binary / Docker / live URL) and *Option B* for developers (clone, install, run, build).
  - Reference tables for ports, environment variables, APIs, or feature comparisons.
- **Living Architecture, Design & AI-Agent Specs:** Maintain explicit specification files (`DESIGN_PRINCIPLES.md`, `ARCHITECTURE.md`, `API_CONTRACTS.md`, and `AGENTS.md`) so human contributors, maintainers, and AI coding agents follow the exact same visual, naming, and architectural rules.
- **Release Notes & Changelogs:** Maintain `CHANGELOG.md` and per-release notes (`RELEASE_NOTES_vX.Y.Z.md`) documenting breaking changes, migrations, and verified test counts.

---

## 3. Codebase Architecture & Modularity
- **Separation of Concerns:** Keep presentation (`screens/`, `components/`), business/network logic (`services/`, `lib/`), configuration (`config/`), and design tokens (`theme/`) strictly separated.
- **Single-Responsibility Modules:** Each service or module should own one clear domain (e.g., `AuthService`, `SettingsService`, `DiscoveryService`, `SocketService`) with explicit interfaces and zero circular dependencies.
- **Type Safety & Schema Validation:** Use strict TypeScript (`tsc --noEmit`), typed Python/Go/Java models, and runtime boundary validation (e.g., Zod, Pydantic) for all external inputs, network payloads, and persisted JSON.
- **No Dead Code or Dummy Controls:** Every UI control, API route, and feature flag in `main` must be wired to real, tested behavior—never ship placeholder buttons or unreferenced files.

---

## 4. UI/UX & Design System Discipline
- **Single Source of Design Tokens:** Centralize colors, typography, spacing, border radii, and elevation in one theme layer, supporting System Dark/Light modes cleanly.
- **Consistent Component Geometry & Overflow Safety:** Standardize modal, row, and button dimensions; guard dynamic text (hostnames, IPs, long titles) against clipping or layout shifts.
- **Non-Intrusive State & Edit Modes:** Overlays, drawers, and edit HUDs should float cleanly without reflowing the underlying layout, and every async action must expose clear loading, empty, success, and error states.
- **Accessibility & Ergonomics:** Use semantic markup/roles, keyboard navigation, high-contrast ink tokens, and touch-friendly hit targets.

---

## 5. Security, Privacy & Data Integrity
- **Zero Secrets & Secret Scanning:** Never hardcode API keys, tokens, passwords, or signing keys. Provide `.env.example` with dummy placeholders, load secrets strictly from environment variables or OS secure storage (`SecureStore`, Keychain, KMS), and enable **GitHub Secret Scanning** + push protection.
- **Supply-Chain & CI/CD Hardening (OpenSSF Baseline):**
  - Enable **Dependabot** (`.github/dependabot.yml`) and static analysis (**GitHub CodeQL** / SAST) on PRs.
  - Pin third-party GitHub Actions to full commit SHAs (not mutable tags) and restrict `GITHUB_TOKEN` permissions (`contents: read` by default).
  - Require **branch protection** on `main` (PR reviews + passing CI checks, no force-pushes) and **2FA** for maintainers.
- **Binary Trust & Code Signing:** Document verification and signing in `CODE_SIGNING.md` and publish **SHA-256 checksums** alongside `.exe`, `.apk`, or `.dmg` release binaries.
- **Defense in Depth:**
  - Validate and sanitize all untrusted inputs, file uploads, and path parameters on the server.
  - Use timing-safe comparisons (`crypto.timingSafeEqual`) for tokens/OTPs, rate-limiting/lockouts on sensitive endpoints, and least-privilege RBAC.
  - Protect state-changing operations with atomic database transactions or conditional updates to prevent race conditions.
- **Privacy by Design:** Minimize data collection, avoid unnecessary third-party telemetry, prefer local/LAN processing when cloud round-trips aren't needed, and document data handling in `PRIVACY_POLICY.md`.

---

## 6. Reliability, Performance & Concurrency
- **Right Protocol & Storage for the Job:** Match transport and storage to workload constraints (e.g., UDP for `<1ms` continuous motion vs. TCP/WebSocket for ordered state; SSE/WebSockets for live telemetry; integer minor units for currency/FinOps).
- **Graceful Degradation:** Support offline modes, automatic reconnects with backoff, explicit timeouts, and clear recovery actions when networks or dependencies drop.
- **Deterministic Persistence:** Persist user settings and state reliably across restarts, with schema versioning and export/backup support where appropriate.

---

## 7. Testing & Automated Quality Gates
- **Multi-Layer Test Pyramid:**
  - **Unit Tests:** Pure business logic, calculators, validators, and state reducers.
  - **Integration & API Tests:** Database constraints, auth guards, error codes (`401`, `403`, `409`, `423`), and contract schemas.
  - **Concurrency & E2E Tests:** Parallel race-condition tests for critical locks/reservations and headless UI/viewport checks for web/mobile flows.
- **Non-Negotiable Local & CI Checks:** Every PR and release should pass linting, formatting, strict typechecking, unit/integration tests, and production builds (`npm run build`, `tsc --noEmit`, `py_compile`, `gradlew assembleRelease`) without skipped or weakened assertions.

---

## 8. Git Workflow, CI/CD & Release Engineering
- **Conventional Commits & Focused PRs:** Use structured commit messages (`feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`) and keep commits atomic and reviewable.
- **Branch Protection & CI Automation:** Enforce branch protection on `main` and run lint, typecheck, CodeQL/SAST, tests, and build verification automatically via GitHub Actions on every push/PR.
- **Semantic Versioning & Reproducible Releases:** Tag releases (`v1.0.0`, `v2.0.0`) and attach verified, ready-to-run artifacts (`.exe`, `.apk`, Docker images, SHA-256 checksums) directly to GitHub Releases.
- **Sync Check Before Shipping:** Ensure `README.md`, screenshots, website links, `CHANGELOG.md`, and Release binaries all match the exact shipped version.

