# MCP Server Configuration

This document lists every MCP server referenced in the Bulwark agent specs and which agents use each one. It is the single source of truth for MCP allocations.

## Server Catalog

| Server | Purpose |
|--------|---------|
| **Filesystem MCP** | Read/write local files - source code, docs, reports, artifacts |
| **GitHub MCP** | Repos, PRs, issues, commits, reviews, Security Advisories |
| **Sequential Thinking MCP** | Multi-step reasoning for complex analysis |
| **Web Fetch MCP** | External HTTP fetches for research, intel feeds, references |
| **Memory/Knowledge MCP** | Structured access to the Memory Lead's knowledge base |
| **Figma MCP** | Direct integration with Figma files, components, design tokens |
| **Accessibility Scanner MCP** | Automated a11y scans (axe-core, WAVE, Lighthouse) |
| **Visual Regression MCP** | UI screenshot capture and comparison |
| **Design Tokens MCP** | Color palette, typography, spacing token management |
| **Playwright/Browser MCP** | Browser automation for E2E and UI testing |
| **Docker/Container Registry MCP** | Container image builds, tags, scans |
| **Shodan/Censys MCP** | External attack surface discovery |
| **OSV/CVE Database MCP** | Direct vulnerability database lookups |

## Agent → Server Matrix

| Agent | Filesystem | GitHub | Seq Think | Web Fetch | Memory | Figma | A11y | Vis Reg | Tokens | Playwright | Docker | Shodan | OSV |
|-------|:----------:|:------:|:---------:|:---------:|:------:|:-----:|:----:|:-------:|:------:|:----------:|:------:|:------:|:---:|
| Orchestrator | ● | ● | ● | | ● | | | | | | | | |
| Research Lead | ● | ● | | ● | ● | | | | | | | | |
| Planner | ● | ● | ● | | ● | | | | | | | | |
| Dev Lead | ● | ● | ● | | ● | | | | | | | | |
| DevOps Lead | ● | ● | | | ● | | | | | | ● | | |
| QA Lead | ● | ● | | | ● | | ● | | | ● | | | |
| Documentation Lead | ● | ● | | ● | ● | | | | | | | | |
| Memory Lead | ● | ● | ● | ● | | | | | | | | | |
| Security Lead | ● | ● | ● | ● | | | | | | | ● | ● | ● |
| Critic Lead | ● | | ● | ● | ● | | | | | | | | |
| UX Lead | ● | ● | | ● | | ● | ● | ● | ● | | | | |

## Notes

- **Memory/Knowledge MCP** is distinct from raw Filesystem MCP: it exposes a structured API over the Memory Lead's knowledge base rather than bare file access. The Memory Lead itself uses Filesystem MCP directly because it owns the underlying storage.
- **Sequential Thinking MCP** is allocated to agents that regularly perform multi-step reasoning. Not every agent needs it.
- **GitHub MCP** access is scoped per agent; the Security Lead and DevOps Lead have broader scopes (Security Advisories, Actions) than others.
- Any **new MCP server** added to the team must be recorded here before it appears in an agent spec.
