# Architecture Documentation

This directory contains the architecture documentation following the [ARC42 template](https://arc42.org/).

## Documentation Structure

The documentation is organized according to the ARC42 architecture documentation template:

1. **[Introduction and Goals](01-introduction-and-goals.md)** - Requirements overview, quality goals, stakeholders
2. **[Constraints](02-constraints.md)** - Technical and organizational constraints
3. **[Context and Scope](03-context-and-scope.md)** - Business and technical context
4. **[Solution Strategy](04-solution-strategy.md)** - Fundamental solution decisions and strategies
5. **[Building Block View](05-building-block-view.md)** - Static decomposition of the system
6. **[Runtime View](06-runtime-view.md)** - Explain the interaction behavior i.e. specific request flow of the technical infrastructure components per use-case. These are documented as PlantUML sequence diagrams (see details in the `Diagrams` section below)
7. **[Deployment View](07-deployment-view.md)** - Technical infrastructure with deployment
8. **[Crosscutting Concepts](08-crosscutting-concepts.md)** - Overall, principal regulations and solution ideas
9. **[Architecture Decisions](09-architecture-decisions.md)** - Important decisions and their rationale
10. **[Quality Requirements](10-quality-requirements.md)** - Quality tree and scenarios
11. **[Risks and Technical Debt](11-risks-and-technical-debt.md)** - Known problems, risks and technical debt
12. **[Glossary](12-glossary.md)** - Important domain and technical terms

## Diagrams

All diagrams are created using PlantUML and stored in the `diagrams/` subdirectory:
- UML Deployment diagrams (`deployment.<environment-name>.puml` files) to explain the arc42 deployment view
- Sequence diagrams (with the naming pattern `interaction.<use-case-number>.<use-case-name>.puml`) to explain the interaction behavior of the technical infrastructure components as defined in the deployment diagrams (make sure the names match!)
- Component diagrams (`.puml` files)
- Other architectural diagrams

### Automatic Diagram Rendering

**PlantUML diagrams are automatically rendered to PNG images** when you commit `.puml` files to the repository:

1. Create or modify a `.puml` file in any directory (typically `docs/diagrams/`)
2. Commit and push your changes
3. GitHub Actions workflow automatically generates PNG images
4. Generated PNGs are committed back to the repository with the same filename

**Example:**
- Source: `docs/diagrams/deployment-example.puml`
- Generated: `docs/diagrams/deployment-example.png`

### Using Diagrams in Markdown

Reference diagrams in your markdown documentation using both source and rendered image:

```markdown
## System Deployment

![Deployment Diagram](diagrams/deployment-example.png)

[View PlantUML Source](diagrams/deployment-example.puml)
```

This allows:
- **Reviewers** to see rendered diagrams directly in GitHub
- **Developers** to view and edit the PlantUML source
- **Documentation** to be self-contained and accessible

### Local Development

For local development and preview, use:

**Option 1: PlantUML CLI**
```bash
plantuml diagrams/*.puml
```

**Option 2: VS Code Extension**
- Install the PlantUML extension
- Use live preview while editing

**Option 3: Docker**
```bash
docker run --rm -v $(pwd):/data plantuml/plantuml:latest -tpng /data/docs/diagrams/*.puml
```

## Document Maintenance

- Keep documentation up-to-date with code changes
- Review and update architecture documentation during sprint planning
- Document significant architectural decisions in the ADR section
- Use clear, concise language
- Include diagrams to illustrate complex concepts

## Contributing to Documentation

1. Follow the ARC42 template structure
2. Use markdown for all documentation
3. Create PlantUML diagrams for visualizations
4. Keep sections focused and well-organized
5. Link related documents
6. Review documentation as part of code review
