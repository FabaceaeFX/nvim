# Neovim Configuration Runbook

This directory contains documented solutions to known issues and debugging procedures.

## Quick Reference

| Issue | Error Signature | File |
|-------|----------------|------|
| Plugin load failure | `Failed to load plugin` / `Error in plugin config` | [plugin-load-failure.md](plugin-load-failure.md) |
| LSP not attaching | `No LSP client found` / `:LspInfo shows 0 clients` | [lsp-not-attaching.md](lsp-not-attaching.md) |

## How to Use This Runbook

### For Humans
Browse the files in this directory to find documented solutions. Each file follows a standard format with error signatures, root causes, and resolution steps.

### For AI Assistants (Claude Code)
When debugging, the AI will automatically search these files for matching error patterns. Trigger this by saying:
- "debug mode"
- "check config"
- "investigate [problem]"
- "why is [feature] not working"

## Adding New Issues

Use the template in `_template.md` to document new issues. Include:
1. Clear error signature (what to grep for)
2. Root cause analysis
3. Step-by-step resolution
4. Prevention measures

## Structure

```
docs/runbook/
├── README.md           # This file
├── _template.md        # Template for new entries
└── issue-name.md       # Individual issue documentation
```
