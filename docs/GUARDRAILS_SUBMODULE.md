# R&D Guardrails Submodule

The `/guardrails` directory is a git submodule pointing to [vorwerk-innovation/rnd-guardrails](https://github.com/vorwerk-innovation/rnd-guardrails).

## Why a Submodule?

- **Independent versioning** - Policies evolve separately from your app
- **Explicit control** - You decide when to adopt new policies
- **Consistency** - Same policies across all teams using this template

## Quick Commands

```bash
# Initialize after cloning
git submodule update --init

# Update to latest policies
cd guardrails && git pull origin main && cd ..
git add guardrails && git commit -m "chore: update guardrails"

# Pin to specific version
cd guardrails && git checkout v1.0.0 && cd ..
git add guardrails && git commit -m "chore: pin guardrails to v1.0.0"

# Check current version
cd guardrails && git log -1 --oneline
```

## How Copilot Uses It

GitHub Copilot automatically includes files from `/guardrails` in its context when generating code. The policies guide Copilot to follow Vorwerk R&D standards.

## Versioning Strategy

Recommended approach:
1. **Development**: Use `main` branch, update frequently
2. **Staging**: Pin to tagged version (e.g., `v1.2.0`)
3. **Production**: Pin to stable tagged version, test updates in staging first

## Troubleshooting

**Submodule not initialized:**
```bash
git submodule update --init
```

**Changes not appearing:**
```bash
cd guardrails && git status  # Check for uncommitted changes
cd .. && git status          # Ensure submodule commit is staged
```

**Reset to known version:**
```bash
cd guardrails && git checkout v1.0.0 && cd ..
git add guardrails && git commit -m "chore: reset guardrails to v1.0.0"
```
