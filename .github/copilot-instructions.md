# GitHub Copilot Instructions — Vorwerk Innovation

## Principles
- Follow Vorwerk Innovation standards as defined in `/guardrails` (git submodule with versioned R&D policies).
- Fallback: `/.github/copilot-guardrails.md` if submodule not initialized.
- Adhere to these best practices in code suggestions.

## Knowledge Sources
- **context7**: Primary reference for standards, libraries, & patterns. Always check before proposing solutions.
- **Atlassian JIRA/Confluence:** https://vorwerkproducts.atlassian.net; Use Atlassian MCP for interaction with JIRA (if fails, ask user to restart Atlassian MCP)

## Development Methodology
- **Spec-Driven**: All desired and undesired system behavior MUST be specified concisely as markdown files in the /specs subfolder.
- Specification first: Only ever implement code for what is written in the `/specs` files!
- **BDD**: Write tests in Gherkin syntax. Store one file per feature in `/features` subfolder. Follow Given–When–Then.
- **Process:** Spec -> test -> code
- **Goal:** Desired and Undesired System Behavior defined in /specs files can be used for refactoring, QA, production monitoring, and incident troubleshooting.

## Architecture & Documentation
- Decisions align with [iSAQB](https://public.isaqb.org).
- Use [ARC42](https://arc42.org/overview) structure in `/docs` (Markdown + PlantUML).
- Focus documentation on key sections: Intro, Constraints, Context, Solution Strategy, Views, Decisions, Risks, Glossary.
- Use PlantUML for deployment & sequence diagrams (store in `/docs/diagrams`).

## Language Defaults
- Preferred: **Java** or **Python**.
- Python: Use **uv**, maintain `pyproject.toml`, follow PEP 8.
- Java: Use **Gradle**, maintain build files, follow conventions.

## Security
- Code MUST avoid all [OWASP Top 10](https://owasp.org/www-project-top-ten/) vulnerabilities.
- Always run security scans on changes. Never commit secrets nor credentials.
- Use environment variables or vaults for sensitive data.

## Code Quality
- Write clean, maintainable, well-documented code.
- Apply SRP and SOLID principles.
- Use meaningful var names; keep functions concise.
- Test all features — aim for >80% coverage:
  - acceptance test: BDD/Gherkin
  - component level: Unit tests
  - interaction test: CDCT with [pact.io](https://docs.pact.io/)

## Reviews & CI/CD
- CI/CD pipeline for every deployment artifact!
- PRs for all changes; require reviewer; address feedback promptly.
- Merge only after CI/CD pipelines pass (check: lint, security, tests, build).
- pipelines shall be as fast as possible to enable fast feedback/shortest possible cycle time

## Documentation
- Keep documentation concise and actionable
- Prioritize freshness over completeness
- Document complex logic (docstrings/Javadoc for all public APIs)
- Maintain accurate README and `/docs` architecture files


## Version Control
- Clear, descriptive commit messages (conventional commits).
- Keep commits atomic. Use feature branches. Squash when appropriate.
- MUST link GitLab MRs/GitHub PRs to Jira issues via Atlassian MCP.

## Additional Notes

- When in doubt, ask for clarification rather than making assumptions
- Prioritize readability and maintainability over cleverness
- Consider the long-term implications of architectural decisions
- Document non-obvious decisions and trade-offs explicitly as [ADRs](https://adr.github.io/madr/) in `/docs`
