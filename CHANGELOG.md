# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [Unreleased]

---

## [1.0.0] - 2026-06-28

### Added

- Initial release of JwtAuthEngine
- Stateless JWT access + refresh token pair issuance
- Configurable auth model (`auth_model`), identifier field, and password field
- Install generator with migration, initializer, and model concern templates
- Endpoints: `signup`, `login`, `logout`, `refresh_token`, `change_password`, `me`, `ping`, `authenticated_ping`
- Service layer: `SignupService`, `LoginService`, `RefreshTokenService`, `ChangePasswordService`, `TokenService`
- Controller concerns: `Authenticatable`, `Rescuable`, `ResponseRenderable`, `Serializable`, `Tokenizable`
- Case-insensitive identifier lookup for string/text columns
- Password field type validation before update
- Global exception handling scoped to engine endpoints only
- Dynamic JWT payload keys based on configured model and identifier
- `JwtAuthEngine::MissingSecretKey` guard before any API call
- Comprehensive compatibility testing infrastructure:
  - Appraisal boundary strategy covering Rails 6.1-8.1 (12 boundary versions)
  - `bin/appraisal_rvm` helper for RVM-isolated gemset testing
  - Two-tier CI workflows: fast required checks + scheduled full matrix
  - GitHub Actions workflows for automated compatibility testing
- Rails 6.1 boot compatibility fix (explicit `require 'logger'`)
- Rails 8.x sqlite3 2.1+ support with conditional gem version override
- Complete test coverage (95% line, 90% branch) with SimpleCov enforcement
- RSpec test suite with 175 examples across all endpoints and services
