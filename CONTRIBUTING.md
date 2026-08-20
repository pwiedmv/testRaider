# Contributing Guidelines

## Code of Conduct

- Be respectful and constructive
- Welcome newcomers
- Focus on facts, not opinions

## Quick Setup

```bash
git clone https://github.com/vorwerk-innovation/raider-repo-template.git
cd raider-repo-template
code .  # Install recommended extensions when prompted
cp .env.template .env  # Optional: for MCP servers
```

## Workflow

### 1. Branch
```bash
git checkout -b feature/your-feature  # or fix/, docs/, refactor/, test/
```

### 2. Change
- Small, focused commits
- Write tests (BDD + unit tests)
- Follow coding standards
- Document as needed

### 3. Quality Checks

**Python:**
```bash
black . && isort . && flake8 . && pytest
```

**Java:**
```bash
./gradlew spotlessApply check test
```

**JavaScript:**
```bash
npm run format && npm run lint && npm test
```

### 4. Commit

Use conventional commits:
```bash
git commit -m "feat(scope): description"
# Types: feat, fix, docs, style, refactor, test, chore
```

### 5. PR

```bash
git push origin feature/your-feature
```

Create PR with:
- Clear title
- What/why description
- Related issue reference
- Test results

## Standards

### Security (OWASP Top 10)
- ✅ No hardcoded secrets
- ✅ Validate all inputs
- ✅ Use parameterized queries
- ✅ Proper auth/authz
- ✅ HTTPS/TLS only
- ✅ Updated dependencies

Never commit secrets. Use `.env` (already in `.gitignore`).

### Code Quality
- >80% test coverage
- BDD for acceptance tests
- Unit tests for logic
- Functions <50 lines
- Follow SOLID principles
- Self-documenting code

### Documentation
- **Code:** Docstrings/Javadoc/JSDoc for public APIs
- **Architecture:** ARC42 in `/docs`, PlantUML diagrams, ADRs

## Review Process

**Authors:** Ensure CI passes, respond to feedback promptly

**Reviewers:** Review within 24-48h, be constructive

## CI Requirements

All PRs must pass:
- ✅ Linting
- ✅ Tests
- ✅ Security scans
- ✅ Build

## Questions?

- Check `/docs`
- Search existing issues
- Ask in Confluence/Context7
- Create new issue with details
