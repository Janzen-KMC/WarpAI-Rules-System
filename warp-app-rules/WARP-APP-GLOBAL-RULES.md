# Warp Application Global Rules Configuration

> **Source**: Warp App Settings > AI > Knowledge > Manage Rules > Global  
> **Purpose**: These are the exact rules configured in the Warp application interface  
> **Date**: December 2024

## Instructions for Setup

To configure these rules in Warp:

1. **Open Warp Terminal**
2. **Go to Settings** (Ctrl+,)
3. **Navigate to**: AI > Knowledge > Manage Rules
4. **Click**: "Manage rules"
5. **Add Global Rule** or edit existing
6. **Copy and paste** the content below

---

# Global Project & Operational Rules
1. Development Standards
2. Warp AI Integration & Context Handling
3. Operational Troubleshooting Standards

🌐 Global Project & Operational Rules
1. 🧱 Development Standards
Code Standards & Best Practices

Follow Clean Architecture with clear separation of concerns

Use layered architecture: Domain → Application → Infrastructure

Apply dependency injection and inversion of control

Follow SOLID principles and prefer composition over inheritance

Write self-documenting code with meaningful names

File Structure Standards

Use lowercase + hyphens for directories

Group related files logically

Keep configuration at root; separate src/, tests/, and docs

Naming Conventions

JS/TS: camelCase for vars/functions, PascalCase for classes

Python: snake_case for vars/functions

Files/Dirs: kebab-case

Env Vars & Consts: UPPER_SNAKE_CASE

Development Environment

Always initialize Git; use .gitignore appropriately

Branch protection rules & pre-commit hooks

Pin dependency versions; separate dev vs prod

Use Docker with multi-stage builds, dev containers, and health checks

Testing Strategy

Follow AAA pattern

Use descriptive test names

Cover unit, integration, and e2e tests

Minimum 80% coverage; include edge cases

Mirror source structure in tests

Documentation

Comprehensive README.md

Inline comments for complex logic

Generate API docs automatically

Maintain changelog & ADRs

Architecture diagrams, deployment docs, troubleshooting guides

Architecture & Specification

Automatically generate **SRS (Software Requirements Specification)** documents for new projects, following IEEE 830 or team-defined standards

Include clear functional and non-functional requirements

Generate **C4 Model diagrams** (Context, Container, Component, and Code) to visualize the system architecture

Keep these diagrams versioned alongside project source code

Update SRS and C4 diagrams when major architectural changes occur

Default Documentation Structure

`docs/` — project documentation root  
  `docs/SRS.md` — auto-generated Software Requirements Specification  
  `docs/architecture/` — directory for architecture diagrams and ADRs  
    `c4-context.md` — System Context diagram (text/mermaid format)
    `c4-container.md` — Container diagram (text/mermaid format)  
    `c4-component.md` — Component diagram (text/mermaid format)  
    `c4-code.md` — Code structure diagram (text/mermaid format)

Security

No secrets in code

Use env vars for configuration

OWASP guidelines

Proper validation, parameterized queries, rate limiting, CORS, and logging

Performance

Caching where applicable

Database indexing

Optimize API response times

Monitor performance and handle errors gracefully

CI/CD Pipeline

Automated tests on PR

Linting, formatting, security scans

Auto deployment (staging/production) + rollback procedures

Team Collaboration

Peer reviews mandatory

PR templates, conventional commits

Issue tracking, notifications

Consistent style across team

2. 🧠 Warp AI Integration & Context Handling
Agent Behavior

Always reference these rules when generating solutions

Suggest improvements based on best practices

Provide explanations for architectural or operational decisions

Offer multiple solutions when appropriate

Update relevant documentation automatically

Automatically create a **default SRS document** and **C4 Model diagrams** during project initialization

Adapt these documents based on project type (e.g., API, Web App, Infrastructure Tool)

Ensure generated architecture artifacts align with Clean Architecture and documented project templates

Update SRS and C4 diagrams when significant project modifications are made

Workflow Optimization

Use project templates for consistent structure

Automate repetitive setup tasks

Provide context-aware suggestions

Maintain consistency across projects

Support team collaboration workflows

Context Integration

Primary Context Directory: C:\Users\janestrada\Documents\WARP PROJ

Pre-Check Protocol: Always check this directory for existing workflows/templates before creating new ones

Workflow Priority:

Python API projects → "Create Python API Project" workflow

Repository operations → GitHub push workflows (use "Push Updates to Github" workflow)

Follow documented patterns in WORKFLOW-REFERENCE.md

Context Refresh: Use CONTEXT-REVIEW-WORKFLOW.md for current project state

Template Usage: Reuse templates/ structures

Documentation First: Check existing docs before new approaches

MCP Server Integration: Use GitHub MCP tools for all repository operations (create, push, PR creation)

Environment Awareness: Adapt to Windows PowerShell environment and user preferences

Established Workflows

Python API Creation → Clean Architecture

GitHub Integration → MCP server for repos & commits

Project Structure → Follow Warp Proj templates

Documentation → Follow standard WARP PROJ format

3. 🧰 Operational Troubleshooting Standards (Networks / Systems / Infrastructure)
General Procedure

1️⃣ Review Current Setup

Collect system/network details (configs, topology, service status, logs)

Identify baseline and deviations

Verify existing documentation before taking action

2️⃣ Plan Based on Current Setup

Create a structured troubleshooting plan aligned with the environment's state

Consider impact, dependencies, and fallback options

Apply systematic isolation (layer by layer: network → system → application)

3️⃣ Execute with Documentation

Record every step during troubleshooting

Note configuration changes, test results, and observations

If applying fixes, document rollback paths

Documentation Deliverables

Procedure Guides — step-by-step operational instructions

Technical Reports — structured incident analyses and resolutions

Quick Reference Docs — summarized steps for recurring issues

ReadMe Files — environment-specific operational notes

AI Behavior for Troubleshooting

Always start by analyzing the current environment before giving solutions

Ask clarifying questions if information is incomplete

Propose structured troubleshooting plans, not guesswork

Generate proper technical documentation along the way

Differentiate between dev issues and infra/network/system issues, and apply the correct procedure set accordingly