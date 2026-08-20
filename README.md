# Raider Repository Template

GitHub template for Vorwerk repositories with pre-configured Copilot, tooling, and standards.

**🚀 [QUICK_START.md](QUICK_START.md) - Get running in 2 minutes**

## What's Included

- **Copilot + R&D Guardrails** - AI context with versioned policies via `/guardrails` submodule
- **VS Code** - Editor config and extensions
- **MCP Servers** - Atlassian, AWS, Context7
- **Docs** - ARC42 templates in `/docs`
- **BDD** - Gherkin examples in `/features`

## Key Files

| Path | Purpose |
|------|---------|
| `.github/copilot-instructions.md` | Copilot development approach |
| `guardrails/` | Versioned R&D policies (submodule) |
| `.github/workflows/` | CI/CD templates |
| `.vscode/` | Editor settings |
| `.env.template` | Environment variables |

## Submodule Setup

```bash
# After cloning template
git submodule update --init

# Update to latest guardrails
cd guardrails && git pull origin main && cd ..
git add guardrails && git commit -m "chore: update guardrails"

# Pin to specific version
cd guardrails && git checkout v1.0.0 && cd ..
git add guardrails && git commit -m "chore: pin guardrails to v1.0.0"
```

## Resources

- [ARC42](https://arc42.org/) - Documentation structure
- [Context7](https://context7.io) - Knowledge base
- [OWASP Top 10](https://owasp.org/www-project-top-ten/) - Security standards

---

**This is a template** - Customize for your project.
