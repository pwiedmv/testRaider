Feature: Example Feature for BDD Testing
  As a developer
  I want to have example BDD tests
  So that I can understand how to write Gherkin scenarios

  Background:
    Given the application is properly configured
    And all dependencies are installed

  Scenario: Successful feature implementation
    Given I have a requirement to implement
    When I follow the BDD approach
    And I write a Gherkin scenario first
    And I implement the step definitions
    And I write the actual code
    Then the feature should work as expected
    And the test should pass

  Scenario: Security validation passes
    Given I have implemented a new feature
    When I run the OWASP Top 10 security checks
    Then no critical vulnerabilities should be found
    And the security scan should pass

  Scenario Outline: Code quality checks
    Given I have written code in <language>
    When I run the linter with <tool>
    Then the code should pass all style checks
    And follow the <language> conventions

    Examples:
      | language   | tool      |
      | Python     | pylint    |
      | Python     | flake8    |
      | Java       | checkstyle|
      | JavaScript | eslint    |

  @documentation
  Scenario: Documentation is up-to-date
    Given I have made code changes
    When I check the documentation
    Then the README should reflect the changes
    And the ARC42 documentation should be updated
    And PlantUML diagrams should be current

  @integration
  Scenario: MCP server integration works
    Given the MCP configuration is set up
    When I connect to the Atlassian MCP server
    Then I should be able to query JIRA issues
    And I should be able to read Confluence pages

  @integration
  Scenario: Context7 integration
    Given the Context7 MCP server is configured
    When I query for organizational standards
    Then I should receive relevant documentation
    And the response should contain code examples
