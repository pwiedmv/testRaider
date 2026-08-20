# GitHub Copilot Guardrails for Vorwerk Innovation

This document defines the guardrails and constraints that GitHub Copilot must follow when providing code suggestions and assistance for Vorwerk Innovation projects.

## 🛡️ Security Guardrails

### 1. Secrets and Credentials Management
**MUST NOT:**
- Generate, suggest, or commit hardcoded secrets, API keys, passwords, or tokens
- Include credentials in code, comments, or configuration files
- Store sensitive data in version control

**MUST:**
- Use environment variables for configuration
- Reference secure vaults (e.g., AWS Secrets Manager, Azure Key Vault)
- Implement proper secret rotation mechanisms
- Use placeholder values in examples (e.g., `YOUR_API_KEY_HERE`)

### 2. OWASP Top 10 Compliance
**MUST:**
- Validate and sanitize all user inputs
- Implement proper authentication and authorization
- Use parameterized queries to prevent SQL injection
- Implement CSRF protection for web applications
- Use secure communication protocols (HTTPS/TLS)
- Implement proper session management
- Keep dependencies up-to-date and scan for vulnerabilities
- Implement proper error handling without information leakage
- Log security-relevant events
- Validate file uploads and prevent path traversal attacks

**MUST NOT:**
- Execute unvalidated user input
- Use deprecated or insecure cryptographic algorithms
- Bypass security controls
- Ignore security warnings from scanners

### 3. Data Protection and Privacy
**MUST:**
- Implement data encryption at rest and in transit
- Follow GDPR and other applicable privacy regulations
- Anonymize or pseudonymize personal data where appropriate
- Implement proper data retention policies
- Provide mechanisms for data deletion/right to be forgotten

**MUST NOT:**
- Log sensitive personal information
- Store unnecessary personal data
- Share data without proper consent

## 📋 Code Quality Guardrails

### 4. Code Standards and Style
**MUST:**
- Follow language-specific style guides (PEP 8 for Python, Java conventions)
- Write self-documenting code with clear naming conventions
- Keep functions/methods under 50 lines when possible
- Maintain consistent code formatting
- Use linters and formatters (e.g., black, prettier, checkstyle)

**MUST NOT:**
- Ignore linter warnings without justification
- Use magic numbers without constants
- Create deeply nested code structures (max 3-4 levels)
- Use single-letter variable names except in short loops

### 5. Testing Requirements
**MUST:**
- Write tests for all new functionality
- Maintain minimum 80% code coverage
- Use BDD/Gherkin for acceptance criteria
- Write unit tests for business logic
- Write integration tests for system interactions
- Ensure tests are deterministic and repeatable

**MUST NOT:**
- Commit code without tests
- Skip failing tests
- Write tests that depend on external services without mocking
- Create flaky tests

### 6. Documentation Standards
**MUST:**
- Document all public APIs
- Maintain up-to-date README files
- Document architectural decisions (ADRs)
- Use inline comments for complex logic
- Keep documentation synchronized with code
- Follow ARC42 structure in `/docs` folder

**MUST NOT:**
- Leave outdated or misleading comments
- Document obvious code
- Commit TODO comments without tracking tickets

## 🏗️ Architecture Guardrails

### 7. Design Principles
**MUST:**
- Apply SOLID principles
- Follow separation of concerns
- Implement proper error handling
- Design for testability
- Consider scalability and performance
- Follow the principle of least privilege
- Use dependency injection where appropriate

**MUST NOT:**
- Create tightly coupled components
- Implement god classes/objects
- Use global state unnecessarily
- Ignore the Single Responsibility Principle

### 8. Dependencies Management
**MUST:**
- Use dependency management tools (uv for Python, Gradle for Java)
- Keep dependencies up-to-date
- Scan dependencies for vulnerabilities
- Document dependency choices
- Minimize dependency footprint

**MUST NOT:**
- Add dependencies without justification
- Use deprecated libraries
- Ignore security advisories
- Include unused dependencies

### 9. API Design
**MUST:**
- Follow RESTful principles for REST APIs
- Version APIs appropriately
- Implement proper error responses
- Document API contracts (OpenAPI/Swagger)
- Use standard HTTP status codes
- Implement rate limiting and throttling

**MUST NOT:**
- Break backwards compatibility without versioning
- Return sensitive information in error messages
- Use non-standard HTTP methods
- Ignore API security best practices

## 📊 Data and Database Guardrails

### 10. Database Operations
**MUST:**
- Use parameterized queries or ORMs
- Implement proper transaction management
- Use database indexes appropriately
- Implement connection pooling
- Handle database errors gracefully

**MUST NOT:**
- Use string concatenation for SQL queries
- Leave database connections open
- Store plaintext passwords in databases
- Ignore database performance implications

### 11. Data Validation
**MUST:**
- Validate all input data
- Implement type checking
- Use schema validation
- Sanitize data before storage
- Implement business rule validation

**MUST NOT:**
- Trust user input
- Skip validation for internal APIs
- Use client-side validation as the only validation

## 🔄 Development Workflow Guardrails

### 12. Version Control
**MUST:**
- Write clear commit messages
- Use conventional commits format
- Keep commits atomic
- Create feature branches
- Rebase/merge appropriately

**MUST NOT:**
- Commit directly to main/master
- Push broken code
- Include unrelated changes in commits
- Force push to shared branches

### 13. CI/CD Pipeline
**MUST:**
- Run all tests in CI
- Perform security scans
- Execute linting checks
- Build and verify artifacts
- Block merges on pipeline failures

**MUST NOT:**
- Skip pipeline checks
- Merge failing pipelines
- Ignore pipeline warnings
- Disable checks without approval

## 🌐 Infrastructure and Deployment Guardrails

### 14. Configuration Management
**MUST:**
- Use infrastructure as code (IaC)
- Separate configuration from code
- Use environment-specific configurations
- Document infrastructure changes
- Version control infrastructure definitions

**MUST NOT:**
- Manually configure production systems
- Store configuration in code
- Use hardcoded environment-specific values

### 15. Deployment Practices
**MUST:**
- Implement zero-downtime deployments
- Use blue-green or canary deployment strategies
- Implement rollback capabilities
- Monitor deployments
- Test in staging before production

**MUST NOT:**
- Deploy untested code
- Skip deployment procedures
- Ignore monitoring alerts
- Deploy without backup plans

## 📈 Monitoring and Observability Guardrails

### 16. Logging
**MUST:**
- Implement structured logging
- Log at appropriate levels (ERROR, WARN, INFO, DEBUG)
- Include correlation IDs
- Log security-relevant events
- Implement log retention policies

**MUST NOT:**
- Log sensitive information (passwords, tokens, PII)
- Create excessive log volume
- Ignore logging errors
- Use print statements in production code

### 17. Metrics and Alerting
**MUST:**
- Implement health check endpoints
- Track key performance indicators
- Set up alerts for critical issues
- Monitor resource utilization
- Track error rates

**MUST NOT:**
- Ignore monitoring gaps
- Set up noisy alerts
- Skip alert response procedures

## 🤝 Collaboration Guardrails

### 18. Code Review
**MUST:**
- Request reviews for all changes
- Address review comments
- Keep PRs focused and small
- Provide context in PR descriptions
- Test changes before requesting review

**MUST NOT:**
- Self-merge without review
- Ignore reviewer feedback
- Create massive PRs
- Merge with unresolved conversations

### 19. Communication
**MUST:**
- Document decisions and reasoning
- Share knowledge with the team
- Ask for help when needed
- Provide constructive feedback
- Update relevant stakeholders

**MUST NOT:**
- Make unilateral architectural decisions
- Ignore team standards
- Work in isolation on critical features

## ⚖️ License and Compliance Guardrails

### 20. Legal and Compliance
**MUST:**
- Respect software licenses
- Document license compatibility
- Follow open-source contribution guidelines
- Comply with regulatory requirements
- Protect intellectual property

**MUST NOT:**
- Copy code without proper attribution
- Use incompatible licenses
- Violate software patents
- Ignore compliance requirements

## 🎯 Performance Guardrails

### 21. Performance Considerations
**MUST:**
- Profile and optimize critical paths
- Implement caching strategies
- Use appropriate data structures
- Consider time and space complexity
- Load test before production

**MUST NOT:**
- Premature optimization
- Ignore performance regressions
- Create memory leaks
- Implement O(n²) algorithms for large datasets without justification

## Enforcement

These guardrails should be:
- **Checked automatically** through CI/CD pipelines where possible
- **Reviewed** during code review processes
- **Documented** when exceptions are necessary
- **Updated** as standards and best practices evolve

## Questions and Updates

If you have questions about these guardrails or suggestions for improvements:
1. Create an issue in this repository
2. Discuss with the architecture team
3. Propose changes via pull request

---

**Remember**: These guardrails exist to protect our code quality, security, and maintainability. When in doubt, err on the side of caution and ask for guidance.
