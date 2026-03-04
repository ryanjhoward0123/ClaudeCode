# CLAUDE.md

This file provides guidance for AI assistants (Claude and others) working in this repository. It documents project structure, development workflows, conventions, and important behaviors to follow.

---

## Repository Overview

**Repository**: ClaudeCode (`ryanjhoward0123/ClaudeCode`)
**Purpose**: This repository is configured for AI-assisted development using Claude Code. It establishes the conventions and workflows for human-AI collaborative software development.

---

## Git Workflow

### Branch Naming

All Claude-initiated branches follow this convention:

```
claude/<task-description>-<session-id>
```

Examples:
- `claude/add-claude-documentation-7fQrS`
- `claude/fix-auth-bug-aB3xY`
- `claude/refactor-api-client-9kLmN`

**Never push to `main` or `master` directly.** Always work on a feature branch.

### Commit Practices

- Write clear, descriptive commit messages in the imperative mood
- Keep commits focused — one logical change per commit
- Commit signing is enabled (SSH-based GPG); do not bypass with `--no-gpg-sign`
- Do not use `--no-verify` to skip pre-commit hooks; fix the underlying issue instead
- Prefer creating new commits over amending published commits

**Commit message format:**

```
<type>: <short summary>

<optional body explaining why, not what>
```

Types: `feat`, `fix`, `refactor`, `docs`, `test`, `chore`, `style`

### Push Instructions

Always push with upstream tracking:

```bash
git push -u origin <branch-name>
```

If a push fails due to network errors, retry up to 4 times with exponential backoff (2s, 4s, 8s, 16s).

### Pull Request Workflow

1. Develop all changes on a feature branch
2. Commit with descriptive messages
3. Push to the remote branch
4. Open a PR targeting `main` via `gh pr create`

PR titles should be under 70 characters. Include a summary and test plan in the PR body.

---

## Development Guidelines for AI Assistants

### General Principles

- **Read before modifying**: Always read a file before editing it. Understand existing code before suggesting changes.
- **Minimal changes**: Only make changes directly requested or clearly necessary. Do not refactor surrounding code, add comments to unmodified sections, or introduce features not asked for.
- **No premature abstraction**: Three similar lines of code is better than a premature helper. Only abstract when there are three or more concrete use cases.
- **No over-engineering**: Avoid feature flags, backwards-compatibility shims, or extra configurability unless explicitly requested.
- **No unnecessary files**: Prefer editing existing files over creating new ones. Do not create `*.md` documentation unless explicitly asked.

### Security

- Never introduce SQL injection, XSS, command injection, or other OWASP Top 10 vulnerabilities
- Validate input only at system boundaries (user input, external APIs) — trust internal code and framework guarantees
- Do not commit secrets, credentials, `.env` files, or API keys
- Do not use destructive git commands (force push, reset --hard, clean -f) without explicit user confirmation

### Confirming Risky Actions

Pause and confirm with the user before:
- Deleting files, branches, or database tables
- Force pushing or amending published commits
- Sending messages or posting to external services
- Modifying shared infrastructure, CI/CD pipelines, or permissions
- Any action that affects state outside the local working directory

### Tool Usage Priority

| Task | Preferred Tool |
|------|---------------|
| Read a file | `Read` tool |
| Edit a file | `Edit` tool |
| Create a file | `Write` tool |
| Search file names | `Glob` tool |
| Search file contents | `Grep` tool |
| Run shell commands | `Bash` tool (last resort) |

---

## Project Conventions

### File Organization

When source code is added to this repository, follow these conventions (update this section as the project grows):

```
/
├── CLAUDE.md          # This file — AI assistant guidance
├── README.md          # Human-facing project overview
├── src/               # Primary source code
├── tests/             # Test files mirroring src/ structure
├── docs/              # Additional documentation
└── scripts/           # Build, deployment, utility scripts
```

### Naming Conventions

Establish and document naming conventions here as the codebase grows:

- **Files**: Use the convention appropriate for the language (e.g., `kebab-case.ts`, `snake_case.py`, `PascalCase.java`)
- **Variables/Functions**: Follow language-idiomatic style
- **Test files**: Name tests to mirror source files (e.g., `auth.ts` → `auth.test.ts`)
- **Branches**: `claude/<description>-<id>` for AI-created branches; `<type>/<description>` for human-created branches

### Code Style

Document linter/formatter configuration here once established. In the meantime:

- Follow the existing style of the file being modified
- Do not reformat code unrelated to the current change
- Run linters and formatters before committing (if configured)

---

## Commands Reference

### Common Git Commands

```bash
# Check current status
git status

# View recent commits
git log --oneline -10

# Stage specific files (avoid `git add -A` to prevent accidentally staging secrets)
git add <file1> <file2>

# Commit with message
git commit -m "feat: add user authentication"

# Push branch upstream
git push -u origin <branch-name>

# Fetch a specific remote branch
git fetch origin <branch-name>
```

### Creating a Pull Request

```bash
gh pr create \
  --title "feat: short description under 70 chars" \
  --body "$(cat <<'EOF'
## Summary
- What changed and why

## Test plan
- [ ] Manual verification steps
- [ ] Automated tests pass
EOF
)"
```

---

## Testing

*(Update this section when tests are added to the project.)*

- Run tests before committing changes
- Do not commit code that causes test failures
- Keep test coverage meaningful — test behavior, not implementation details
- Test files should live alongside or mirror the structure of source files

---

## Environment & Configuration

*(Update this section as configuration is added.)*

- Do not hardcode environment-specific values — use environment variables
- Document required environment variables in a `.env.example` file (never commit `.env`)
- Configuration files: add paths here as they are created

---

## Updating This File

This CLAUDE.md should be kept current as the project evolves. Update it when:

- New tools, frameworks, or dependencies are added
- Coding conventions are established or changed
- New development workflows are introduced
- Important architectural decisions are made

Last updated: 2026-03-04
