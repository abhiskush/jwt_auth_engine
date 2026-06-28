# Contributing to JwtAuthEngine

Thank you for considering contributing to JwtAuthEngine! Every contribution helps make this gem better for the community.

---

## How to Contribute

### Reporting Bugs

1. Check existing [issues](https://github.com/abhiskush/jwt_auth_engine/issues) to avoid duplicates
2. Open a new issue with:
   - A clear, descriptive title
   - Steps to reproduce the problem
   - Expected vs actual behavior
   - Ruby/Rails version and relevant environment details

### Suggesting Features

Open an issue with the `enhancement` label describing:

- The problem you're trying to solve
- Your proposed solution
- Any alternatives you've considered

### Submitting Code Changes

1. **Fork** the repository
2. **Clone** your fork locally
3. **Create a branch** from `main`:
   ```zsh
   git checkout -b feature/your-feature-name
   ```
4. **Make your changes** — follow the existing code style and conventions
5. **Write tests** for any new functionality
6. **Run the test suite** to ensure nothing is broken:
   ```zsh
   bundle exec rspec
   ```
7. **Commit** with a clear, concise message:
   ```zsh
   git commit -am 'Add support for XYZ'
   ```
8. **Push** to your fork:
   ```zsh
   git push origin feature/your-feature-name
   ```
9. **Open a Pull Request** against `main`

---

## Development Setup

```zsh
git clone https://github.com/abhiskush/jwt_auth_engine.git
cd jwt_auth_engine
bin/setup
```

Use `bin/console` for an interactive prompt to experiment with the gem.

---

## Running Tests

The gem uses RSpec with a dummy Rails app and enforces minimum **95% line coverage** and **90% branch coverage** via SimpleCov.

```zsh
# Run full test suite
bundle exec rspec

# Run with verbose output
bundle exec rspec --format documentation
```

### Testing Against Multiple Rails Versions

We use [Appraisal](https://github.com/thoughtbot/appraisal) to test across
Rails 6.1-8.1 boundary versions:

```zsh
# Generate appraisal gemfiles
bundle exec appraisal generate

# List configured appraisals
bundle exec appraisal list

# Run tests against a specific boundary
bundle exec appraisal rails-7.2-max rspec

# Run tests against all compatible Rails versions
bundle exec appraisal rspec
```

If you use RVM and want strict dependency isolation, use the helper script that
creates one gemset per appraisal:

```zsh
# List appraisals
bin/appraisal_rvm list

# Bootstrap one isolated appraisal environment
bin/appraisal_rvm bootstrap rails-8.1-max

# Run in that appraisal environment (defaults to rspec)
bin/appraisal_rvm run rails-8.1-max
```

> You can only test locally against Rails versions compatible with your Ruby. See the compatibility matrix in the [README](README.md#compatibility-matrix).

### CI Matrix Standards

This project follows a two-tier compatibility standard:

- Required CI on pull requests and pushes runs a fast boundary matrix in
   [.github/workflows/ci.yml](.github/workflows/ci.yml).
- Full compatibility CI runs a broader Ruby x Rails boundary matrix in
   [.github/workflows/compatibility-full.yml](.github/workflows/compatibility-full.yml)
   on schedule and manual dispatch.

Contributor expectations:

- For normal feature and bug-fix PRs, keep required CI green.
- For release preparation or dependency upgrades, run the full matrix.
- Add exclusions only for objectively invalid Ruby/Rails combinations.

---

## Code Style

- Follow standard Ruby conventions
- Use `frozen_string_literal: true` in all Ruby files
- Keep controllers thin — business logic belongs in services
- Keep concerns focused on a single responsibility
- Use meaningful variable and method names
- Add comments for non-obvious logic

---

## Pull Request Guidelines

- Keep PRs focused — one feature or fix per PR
- Update documentation (README, CHANGELOG) if applicable
- Ensure all tests pass
- Maintain backward compatibility where possible
- Add a CHANGELOG entry under `[Unreleased]`

---

## Code of Conduct

By participating in this project, you agree to abide by the [Code of Conduct](CODE_OF_CONDUCT.md).

---

Thank you for contributing! 🎉
