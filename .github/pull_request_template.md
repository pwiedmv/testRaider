# Pull Request

## Description

Please provide a clear and concise description of the changes in this PR.

## Type of Change

- [ ] Bug fix (non-breaking change which fixes an issue)
- [ ] New feature (non-breaking change which adds functionality)
- [ ] Breaking change (fix or feature that would cause existing functionality to not work as expected)
- [ ] Documentation update
- [ ] Refactoring (no functional changes)
- [ ] Performance improvement
- [ ] Test coverage improvement

## Related Issues

Fixes #(issue number)
Relates to #(issue number)

## Changes Made

### Summary
- Change 1: [Description]
- Change 2: [Description]
- Change 3: [Description]

### Architecture Impact
Does this PR affect the system architecture? If yes, describe the impact.

### Files Changed
List the main files changed and why:
- `file1.py`: [Why changed]
- `file2.java`: [Why changed]

## Testing

### Test Coverage
- [ ] Unit tests added/updated
- [ ] Integration tests added/updated
- [ ] BDD/Gherkin scenarios added/updated
- [ ] Manual testing completed

### Test Results
```
# Paste test results here
```

### Test Coverage Metrics
- Previous coverage: X%
- New coverage: Y%

## Security Checklist

### OWASP Top 10 Compliance
- [ ] Checked for broken access control
- [ ] Validated cryptographic implementations
- [ ] Protected against injection attacks
- [ ] Implemented secure design principles
- [ ] Verified security configuration
- [ ] Checked for vulnerable dependencies
- [ ] Validated authentication/authorization
- [ ] Ensured data integrity
- [ ] Implemented proper logging
- [ ] Protected against SSRF

### Secret Management
- [ ] No secrets, API keys, or credentials in code
- [ ] Environment variables used for configuration
- [ ] Sensitive data properly encrypted

### Security Scan Results
- [ ] Security scan passed
- [ ] No critical vulnerabilities found
- [ ] All identified issues addressed or documented

## Quality Checklist

### Code Quality
- [ ] Code follows project style guidelines
- [ ] Code is self-documenting with clear naming
- [ ] Complex logic is commented
- [ ] No code duplication
- [ ] Functions/methods are small and focused
- [ ] SOLID principles followed

### Linting and Formatting
- [ ] Code has been formatted (black/prettier/etc.)
- [ ] Linter checks pass
- [ ] No linter warnings (or documented exceptions)

### Documentation
- [ ] README.md updated (if needed)
- [ ] Architecture documentation updated (ARC42)
- [ ] API documentation updated
- [ ] Inline code documentation added
- [ ] PlantUML diagrams updated/created
- [ ] Architecture decisions documented (ADR)

### Dependencies
- [ ] No new dependencies added, OR
- [ ] New dependencies justified and documented
- [ ] Dependencies are up-to-date
- [ ] No known vulnerabilities in dependencies

## CI/CD Status

- [ ] All CI checks passing
- [ ] Build successful
- [ ] Tests passing
- [ ] Security scans passing
- [ ] No merge conflicts

## Deployment Considerations

### Database Changes
- [ ] No database changes, OR
- [ ] Migration scripts included
- [ ] Rollback plan documented

### Configuration Changes
- [ ] No configuration changes, OR
- [ ] Configuration changes documented
- [ ] Environment variables updated

### Breaking Changes
- [ ] No breaking changes, OR
- [ ] Breaking changes documented
- [ ] Migration guide provided
- [ ] Stakeholders notified

## Screenshots (if applicable)

Add screenshots to demonstrate UI changes or new features.

## Checklist Before Requesting Review

- [ ] Self-review completed
- [ ] Code tested locally
- [ ] All tests passing
- [ ] Documentation updated
- [ ] Security considerations addressed
- [ ] No debugging code left
- [ ] Commit messages are clear and follow conventions
- [ ] Branch is up-to-date with base branch

## Reviewer Notes

Any specific areas where you'd like reviewer feedback?

## Deployment Plan

Describe how this change should be deployed:
- [ ] Can be deployed immediately
- [ ] Requires coordination with other changes
- [ ] Requires specific deployment steps

## Rollback Plan

Describe how to rollback this change if needed:

1. Step 1
2. Step 2

## Additional Context

Add any other context about the PR here.

---

**For Reviewers:**
- [ ] Code review completed
- [ ] Tests reviewed and adequate
- [ ] Security implications considered
- [ ] Documentation reviewed
- [ ] Approved for merge
