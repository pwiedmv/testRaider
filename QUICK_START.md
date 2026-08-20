# Quick Start

Get your project running in 2 minutes.

## 1. Create Repository

**GitHub UI:** Click **"Use this template"** button

**CLI:**
```bash
gh repo create your-org/your-repo --template vorwerk-innovation/raider-repo-template
```

## 2. Clone & Initialize

```bash
git clone https://github.com/your-org/your-repo.git
cd your-repo
git submodule update --init  # Get R&D guardrails
code .                        # Opens VS Code
```

Install extensions when prompted.

## 3. Optional: MCP Setup

If using JIRA/Confluence/AWS/Context7:

```bash
cp .env.template .env
code .env  # Add your credentials
```

⚠️ Never commit `.env` - it's already in `.gitignore`

## 4. Start Your Project

**Python:**
```bash
mkdir -p src tests && uv init
```

**Java:**
```bash
gradle init
```

**Node.js:**
```bash
npm init -y
```

## What's Pre-Configured

✅ Copilot with R&D guardrails (in `/guardrails` submodule)
✅ VS Code settings + extensions
✅ MCP servers (Atlassian, AWS, Context7)
✅ BDD/Gherkin templates
✅ ARC42 docs structure
✅ CI/CD workflows
✅ OWASP security standards

## Next Steps

1. Edit `README.md` with your project info
2. Update `docs/01-introduction-and-goals.md`
3. Add features to `features/*.feature`
4. Customize `.github/workflows/ci.yml`
5. Start coding (test-first!)

## First Commit Checklist

- [ ] Updated README.md
- [ ] Updated docs
- [ ] Created project structure
- [ ] Added first feature file
- [ ] Customized CI/CD workflow

Done! Questions? Open an issue.
