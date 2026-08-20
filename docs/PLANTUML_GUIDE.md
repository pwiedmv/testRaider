# PlantUML Diagrams Usage Guide

This guide demonstrates how to use PlantUML diagrams in your documentation.

## Example: Deployment Diagram

The deployment diagram shows the system's infrastructure and component deployment:

![Deployment Diagram](diagrams/deployment-example.png)

[View PlantUML Source](diagrams/deployment-example.puml)

### Key Components

- **Client Device:** Web browser accessing the application
- **AWS Cloud:** Hosting infrastructure
  - Application Server with API Gateway
  - Database Server with PostgreSQL
  - Cache Layer with Redis
- **External Services:** JIRA, Confluence, Context7

---

## Example: Sequence Diagram

The sequence diagram illustrates the user authentication flow:

![Authentication Sequence](diagrams/sequence-example.png)

[View PlantUML Source](diagrams/sequence-example.puml)

### Authentication Flow

1. User enters credentials
2. Web app sends request to API Gateway
3. Auth service validates against database
4. On success: JWT token is generated and returned
5. On failure: Error message is displayed

---

## Best Practices

### 1. Always Include Both PNG and Source Link

```markdown
![Diagram Title](diagrams/your-diagram.png)

[View PlantUML Source](diagrams/your-diagram.puml)
```

### 2. Add Descriptive Alt Text

```markdown
![Deployment architecture showing AWS infrastructure](diagrams/deployment.png)
```

### 3. Provide Context

Add a brief description before or after the diagram to explain what readers should focus on.

### 4. Keep Diagrams Focused

- One diagram per concept
- Avoid overcrowding
- Use notes for important details

### 5. Name Files Descriptively

Good:
- `deployment.production.puml`
- `interaction.01.user-login.puml`
- `architecture.component-overview.puml`

Avoid:
- `diagram1.puml`
- `temp.puml`
- `untitled.puml`

---

## Updating Diagrams

When you modify a `.puml` file:

1. Edit the PlantUML source file
2. Commit and push your changes
3. GitHub Actions automatically generates new PNG
4. PNG is committed back to the repository

**Note:** The auto-generated PNG commit includes `[skip ci]` to avoid triggering unnecessary CI runs.

---

## Local Preview

### Using VS Code

1. Install the PlantUML extension
2. Open a `.puml` file
3. Press `Alt+D` (or `Cmd+D` on Mac) for preview

### Using Docker

```bash
# Generate all diagrams in docs/diagrams/
docker run --rm -v $(pwd):/data plantuml/plantuml:latest -tpng /data/docs/diagrams/*.puml

# Generate single diagram
docker run --rm -v $(pwd):/data plantuml/plantuml:latest -tpng /data/docs/diagrams/deployment-example.puml
```

### Using PlantUML CLI

If you have PlantUML installed locally:

```bash
plantuml docs/diagrams/*.puml
```

---

## Troubleshooting

### Diagram Not Rendering in GitHub

1. Check that PNG file exists in the repository
2. Verify the file path in markdown is correct
3. Ensure the workflow ran successfully (check Actions tab)

### Syntax Errors

PlantUML syntax is validated in the CI pipeline. Check the workflow logs if generation fails.

### Large Diagrams

For very large or complex diagrams:
- Consider breaking into multiple smaller diagrams
- Use subdiagrams with links
- Optimize PlantUML includes and sprites

---

## Resources

- [PlantUML Official Documentation](https://plantuml.com/)
- [PlantUML Cheat Sheet](https://plantuml.com/guide)
- [ARC42 Documentation Template](https://arc42.org/)
