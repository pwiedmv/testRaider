# MCP Server Setup Guide

This guide explains how to configure and use the Model Context Protocol (MCP) servers included in this template.

## Overview

MCP (Model Context Protocol) allows AI assistants like GitHub Copilot to access external data sources and tools. This template includes configurations for:

1. **Atlassian MCP Server** - JIRA and Confluence integration
2. **AWS Knowledge Base MCP Server** - AWS Bedrock knowledge base access
3. **Context7 MCP Server** - Organizational knowledge base

## Prerequisites

- Node.js 18+ (for running MCP servers)
- npm or npx
- Appropriate credentials for each service

## Configuration

### Step 1: Create Environment File

```bash
cp .env.template .env
```

Edit `.env` with your actual credentials. **IMPORTANT**: Never commit this file to version control!

### Step 2: Configure Individual Servers

#### Atlassian MCP Server (JIRA & Confluence)

**Required Environment Variables:**
```env
ATLASSIAN_URL=https://your-domain.atlassian.net
ATLASSIAN_USER_EMAIL=your-email@example.com
ATLASSIAN_API_TOKEN=your_api_token
JIRA_PROJECT_KEY=YOUR_PROJECT
CONFLUENCE_SPACE_KEY=YOUR_SPACE
```

**Getting Atlassian API Token:**
1. Go to https://id.atlassian.com/manage-profile/security/api-tokens
2. Click "Create API token"
3. Give it a name and copy the token
4. Add it to your `.env` file

**Test Connection:**
```bash
npx @modelcontextprotocol/server-atlassian --test
```

#### AWS Knowledge Base MCP Server

**Required Environment Variables:**
```env
AWS_REGION=us-east-1
AWS_ACCESS_KEY_ID=your_access_key_id
AWS_SECRET_ACCESS_KEY=your_secret_access_key
AWS_KNOWLEDGE_BASE_ID=your_kb_id
```

**Getting AWS Credentials:**
1. Log in to AWS Console
2. Go to IAM → Users → Your User → Security Credentials
3. Create access key
4. Copy access key ID and secret access key
5. Add them to your `.env` file

**Required IAM Permissions:**
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "bedrock:InvokeModel",
        "bedrock:RetrieveAndGenerate",
        "bedrock:Retrieve"
      ],
      "Resource": "*"
    }
  ]
}
```

**Test Connection:**
```bash
npx @modelcontextprotocol/server-aws-kb --test
```

#### Context7 MCP Server

**Required Environment Variables:**
```env
CONTEXT7_API_KEY=your_api_key
CONTEXT7_API_URL=https://api.context7.io
CONTEXT7_WORKSPACE_ID=your_workspace_id
```

**Getting Context7 Credentials:**
1. Log in to Context7 dashboard
2. Go to Settings → API Keys
3. Generate a new API key
4. Copy the API key and workspace ID
5. Add them to your `.env` file

**Test Connection:**
```bash
node context7-mcp-server --test
```

## Using MCP Servers with GitHub Copilot

### In VS Code

1. **Install GitHub Copilot Extension**
   - Install "GitHub Copilot" extension
   - Install "GitHub Copilot Chat" extension

2. **Configure MCP Servers**
   - The `mcp-config.json` file is already configured
   - Ensure your `.env` file has the correct credentials
   - Restart VS Code to load the configuration

3. **Verify Connection**
   - Open GitHub Copilot Chat
   - Try a query like: "Search JIRA for issues assigned to me"
   - Or: "What does Context7 say about our coding standards?"

### In GitHub Copilot CLI

```bash
# Install GitHub Copilot CLI
gh extension install github/gh-copilot

# Use with MCP context
gh copilot suggest "Create a user story in JIRA"
gh copilot suggest "Query Context7 for Python best practices"
```

## MCP Server Capabilities

### Atlassian Server Capabilities

- **JIRA:**
  - Read issues
  - Create issues
  - Update issues
  - Search issues with JQL
  - Add comments
  - Transition issues

- **Confluence:**
  - Read pages
  - Create pages
  - Update pages
  - Search content
  - List spaces

**Example Queries:**
- "Show me all open bugs in JIRA project ABC"
- "Create a new story in JIRA for user authentication"
- "What does the architecture document in Confluence say about security?"
- "Search Confluence for API documentation"

### AWS Knowledge Base Capabilities

- Query knowledge base
- Retrieve documents
- Semantic search
- RAG (Retrieval-Augmented Generation)

**Example Queries:**
- "What does our AWS knowledge base say about deployment procedures?"
- "Search the knowledge base for best practices on microservices"
- "Query AWS KB for security guidelines"

### Context7 Capabilities

- Read organizational knowledge
- Search documentation
- Retrieve code examples
- Access standards and guidelines

**Example Queries:**
- "What are our Python coding standards in Context7?"
- "Show me examples of REST API implementation from Context7"
- "What does Context7 say about error handling?"

## Troubleshooting

### Connection Issues

**Problem:** Cannot connect to Atlassian
```bash
# Check credentials
curl -u your-email@example.com:your_api_token \
  https://your-domain.atlassian.net/rest/api/3/myself

# Expected: JSON response with user info
```

**Problem:** AWS Knowledge Base access denied
```bash
# Check AWS credentials
aws sts get-caller-identity

# Verify IAM permissions
aws iam get-user-policy --user-name your-user --policy-name your-policy
```

**Problem:** Context7 authentication failed
```bash
# Test API key
curl -H "Authorization: Bearer your_api_key" \
  https://api.context7.io/v1/health

# Expected: 200 OK response
```

### Performance Issues

**Problem:** MCP queries are slow

1. **Check network connectivity**
   ```bash
   ping your-domain.atlassian.net
   ```

2. **Verify server load**
   - Check Atlassian service status
   - Check AWS service health
   - Check Context7 status page

3. **Optimize queries**
   - Use more specific search terms
   - Limit result sets
   - Cache frequently accessed data

### Configuration Issues

**Problem:** MCP servers not loading

1. **Check configuration file**
   ```bash
   # Validate JSON syntax
   jq . mcp-config.json
   ```

2. **Verify environment variables**
   ```bash
   # Check if .env is loaded
   cat .env | grep -v '^#' | grep -v '^$'
   ```

3. **Check logs**
   - VS Code: View → Output → GitHub Copilot
   - CLI: Check terminal output

## Security Best Practices

### Credential Management

- ✅ **DO:** Store credentials in `.env` file
- ✅ **DO:** Use environment variables in CI/CD
- ✅ **DO:** Use secure vaults in production (AWS Secrets Manager, etc.)
- ✅ **DO:** Rotate credentials regularly
- ✅ **DO:** Use least-privilege IAM policies

- ❌ **DON'T:** Commit `.env` to version control
- ❌ **DON'T:** Share credentials in chat or email
- ❌ **DON'T:** Use production credentials for development
- ❌ **DON'T:** Hard-code credentials in configuration files

### Network Security

- Use HTTPS/TLS for all connections
- Validate SSL certificates
- Use VPN for internal services
- Implement IP whitelisting where possible

### Access Control

- Limit MCP server permissions to what's needed
- Use service accounts with restricted access
- Monitor and audit MCP server usage
- Revoke access when no longer needed

## Advanced Configuration

### Adding Custom MCP Servers

To add a custom MCP server:

1. **Add to `mcp-config.json`:**
   ```json
   {
     "mcpServers": {
       "custom-server": {
         "command": "node",
         "args": ["path/to/your/server.js"],
         "env": {
           "API_KEY": "${CUSTOM_API_KEY}"
         },
         "description": "Custom MCP server description"
       }
     }
   }
   ```

2. **Add credentials to `.env`:**
   ```env
   CUSTOM_API_KEY=your_key_here
   ```

3. **Restart VS Code**

### Proxy Configuration

If you're behind a corporate proxy:

```json
{
  "mcpServers": {
    "atlassian": {
      "env": {
        "HTTP_PROXY": "http://proxy.company.com:8080",
        "HTTPS_PROXY": "http://proxy.company.com:8080"
      }
    }
  }
}
```

### Timeout Configuration

Adjust timeouts for slow connections:

```json
{
  "defaults": {
    "timeout": 60000,
    "retries": 5
  }
}
```

## Resources

- [MCP Specification](https://modelcontextprotocol.io/)
- [Atlassian REST API Documentation](https://developer.atlassian.com/cloud/jira/platform/rest/v3/)
- [AWS Bedrock Documentation](https://docs.aws.amazon.com/bedrock/)
- [Context7 Documentation](https://context7.io/docs)

## Support

For issues or questions:
1. Check this guide
2. Review MCP server documentation
3. Check service status pages
4. Contact your team's technical lead
5. Open an issue in this repository
