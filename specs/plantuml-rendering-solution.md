# PlantUML Documentation Rendering - Solution Analysis

## Problem Statement

Currently, PlantUML diagram files (`.puml`) in the GitHub web interface are displayed as plain text source code, making it difficult to quickly understand architecture, workflows, and system design without cloning the repository or using external tools.

## Requirements

1. `.puml` files must be viewable as rendered diagrams directly within the GitHub repository
2. Rendered diagrams and repository information must only be visible to authorized GitHub users
3. Solution should minimize friction for documentation reviewers, new team members, and stakeholders

## Options Analysis

### Option 1: GitHub Actions + Commit to Repository (Auto-generated PNGs)

**Description:**  
Use a GitHub Actions workflow that triggers on commits to automatically generate PNG images from `.puml` files and commit them back to the repository alongside the source files.

**How it works:**
1. Developer commits/updates `.puml` files
2. GitHub Actions workflow is triggered
3. Workflow uses PlantUML Docker container to generate PNG/SVG images
4. Generated images are committed back to the repository in the same directory
5. Markdown files reference both source `.puml` and generated `.png` files

**Pros:**
- ✅ Diagrams rendered natively in GitHub UI
- ✅ Works with private repositories (inherits repo permissions)
- ✅ No external services required
- ✅ Images are versioned alongside source code
- ✅ Works offline after initial generation
- ✅ Simple implementation with existing CI/CD infrastructure

**Cons:**
- ❌ Increases repository size with binary files
- ❌ Creates "noise" commits for image generation
- ❌ Requires manual markdown updates to reference images
- ❌ Can create merge conflicts if multiple branches modify diagrams

**Complexity:** Low  
**Security:** High (fully within GitHub ecosystem)  
**Maintenance:** Low

---

### Option 2: PlantUML Proxy Service with Markdown Links

**Description:**  
Use PlantUML's official rendering service or self-hosted PlantUML server with encoded diagram URLs in markdown files.

**How it works:**
1. PlantUML diagrams are encoded in compressed format
2. Markdown files include image links to PlantUML server: `![Diagram](http://www.plantuml.com/plantuml/proxy?src=https://raw.githubusercontent.com/...)`
3. Diagrams render when viewing markdown in GitHub

**Pros:**
- ✅ No binary files committed to repository
- ✅ Automatic rendering when viewing markdown
- ✅ No workflow automation needed
- ✅ Diagrams always reflect current source

**Cons:**
- ❌ **Violates Requirement #2:** Public PlantUML server can access private repository content
- ❌ Requires raw.githubusercontent.com URLs (exposing source to external service)
- ❌ Self-hosted server requires infrastructure and maintenance
- ❌ Depends on external service availability
- ❌ Potential security/privacy concerns for proprietary diagrams
- ❌ Network dependency for viewing

**Complexity:** Medium (Low for public server, High for self-hosted)  
**Security:** Low (for public server) / Medium (for self-hosted)  
**Maintenance:** Low (for public server) / High (for self-hosted)

**Security Risk:** This option is **NOT RECOMMENDED** for private repositories due to potential data leakage to external services.

---

### Option 3: GitHub Pages with PlantUML Rendering (Private Pages)

**Description:**  
Set up a private GitHub Pages site with a documentation generator (like MkDocs or Sphinx) that includes PlantUML rendering plugin.

**How it works:**
1. Use MkDocs-Material or Sphinx with PlantUML plugin
2. Configure private GitHub Pages (requires GitHub Enterprise or specific repo settings)
3. GitHub Actions workflow builds documentation site from markdown + PlantUML
4. Deployed site renders diagrams on-the-fly or pre-renders during build
5. Access controlled via GitHub authentication

**Pros:**
- ✅ Professional documentation site with search and navigation
- ✅ No binary files in source repository
- ✅ Automatic rendering and deployment
- ✅ Access control via GitHub permissions (if properly configured)
- ✅ Can include additional documentation features (search, version selector, etc.)

**Cons:**
- ❌ Requires GitHub Pages setup and configuration
- ❌ **GitHub Pages may not support private pages on all GitHub plans**
- ❌ More complex setup than other options
- ❌ Requires documentation framework (MkDocs/Sphinx)
- ❌ Additional build step and deployment process
- ❌ Documentation must be browsed separately from code

**Complexity:** High  
**Security:** Medium-High (depends on GitHub Pages configuration)  
**Maintenance:** Medium

**Note:** GitHub Pages for private repositories requires GitHub Pro, Team, or Enterprise. On free plans, Pages are always public.

---

## Recommendation: Option 1 (GitHub Actions + Auto-generated PNGs)

### Rationale

After analyzing all three options against the requirements and constraints, **Option 1** is the recommended approach:

1. **Security Compliance:** Fully satisfies requirement #2 - all rendering happens within GitHub's infrastructure with no external service dependencies
2. **Simplicity:** Leverages existing CI/CD infrastructure (GitHub Actions already in use)
3. **Developer Experience:** Minimal friction - developers just commit `.puml` files as usual
4. **Visibility:** Diagrams render natively in GitHub UI for all authorized users
5. **Reliability:** No external dependencies or network requirements after generation
6. **Cost:** No additional infrastructure or licensing costs

### Trade-offs Acceptance

The repository size increase from binary PNG files is an acceptable trade-off because:
- Modern Git handles binary files efficiently with LFS (optional future enhancement)
- Diagram files are typically small (tens of KBs)
- The documentation value outweighs storage cost
- Version history of images provides useful audit trail

---

## Implementation Plan

### Phase 1: Core Automation (Minimal Implementation)

**Goal:** Automatically generate PNG images from PlantUML files

1. **Create GitHub Actions Workflow** (`/.github/workflows/plantuml-render.yml`)
   - Trigger: On push to `main`, `develop`, or any branch modifying `*.puml` files
   - Steps:
     a. Checkout repository
     b. Find all `.puml` files
     c. Run PlantUML Docker container to generate PNGs
     d. Commit generated PNGs back to repository
     e. Push changes

2. **Update `.gitignore`**
   - Ensure generated PNGs are NOT ignored (allow them to be committed)
   - Consider adding pattern like `!docs/diagrams/*.png` if needed

3. **Update Documentation README** (`/docs/README.md`)
   - Add section explaining auto-generation
   - Document manual generation process for local development
   - Add markdown syntax examples for referencing diagrams

### Phase 2: Documentation Enhancement

4. **Create Markdown Examples**
   - Add example markdown files showing how to embed diagrams
   - Include both source link and rendered image

5. **Update Existing Documentation**
   - Add PNG references to `06-runtime-view.md` for sequence diagrams
   - Add PNG references to `07-deployment-view.md` for deployment diagrams
   - Ensure all ARC42 chapters reference diagrams properly

### Phase 3: Developer Experience

6. **Add Pre-commit Hook (Optional)**
   - Local hook to generate PNGs before commit
   - Helps developers see rendered output immediately
   - Reduces CI/CD overhead

7. **VS Code Integration Documentation**
   - Document PlantUML extension usage
   - Add recommended settings for preview

### Testing & Validation

8. **Test Workflow**
   - Create/modify test `.puml` file
   - Verify PNG generation
   - Verify commit and push
   - Verify rendering in GitHub UI

9. **Security Validation**
   - Confirm no external services accessed
   - Verify repository permissions respected
   - Test with private repository settings

### Acceptance Criteria Validation

- ✅ `.puml` files viewable as rendered diagrams in GitHub (via generated PNGs)
- ✅ Only authorized GitHub users can view (inherits repository permissions)
- ✅ Minimal friction for reviewers (diagrams visible directly in markdown)

---

## Alternative Approaches (Future Enhancements)

### Git LFS for Binary Files
If repository size becomes a concern, use Git Large File Storage (LFS) for PNG files:
```bash
git lfs track "docs/diagrams/*.png"
```

### SVG Instead of PNG
Generate SVG files for better scaling and smaller file sizes:
- Modify workflow to use `-tsvg` flag
- Update documentation to reference `.svg` files

### Diagram Validation
Enhance workflow to validate PlantUML syntax before generation:
- Add validation step (already exists in `ci.yml`)
- Fail PR if diagrams have syntax errors

---

## Implementation Estimate

- **Development Time:** 2-4 hours
- **Testing Time:** 1 hour
- **Documentation Time:** 1 hour
- **Total:** 4-6 hours

---

## Success Metrics

1. **Adoption:** Number of diagrams with generated PNGs
2. **Accessibility:** Time to view diagram reduced from minutes to seconds
3. **Maintenance:** Zero manual diagram generation needed
4. **Security:** No external service dependencies
5. **Developer Satisfaction:** Reduced friction in documentation workflow

---

## Conclusion

Option 1 (GitHub Actions + Auto-generated PNGs) provides the best balance of security, simplicity, and functionality for the requirements. It integrates seamlessly with existing workflows and provides immediate value with minimal overhead.

The implementation is straightforward, leverages existing CI/CD infrastructure, and fully satisfies the security requirement of keeping all content within the authorized GitHub ecosystem.
