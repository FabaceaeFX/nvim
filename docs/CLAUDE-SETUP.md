# Claude Code Setup Guide

This guide explains how to use the Claude Code integration in this Neovim configuration and how to replicate it across other repositories.

## What We've Set Up

```
~/.config/nvim/
├── CLAUDE.md                    # Project overview (already existed)
├── .claude/
│   ├── settings.json            # Environment variables for Claude
│   └── rules/                   # Context rules (auto-loaded by Claude)
│       ├── debugging.md
│       ├── neovim-conventions.md
│       └── plugin-development.md
├── docs/
│   └── runbook/                 # Operational runbooks
│       ├── README.md
│       ├── _template.md
│       ├── lsp-not-attaching.md
│       └── plugin-load-failure.md
├── lua/
│   ├── utils/
│   │   └── claude.lua           # Claude utilities
│   └── plugins/
│       └── claude-integration.lua  # Telescope pickers
└── lua/config/
    └── global.lua               # Added Claude commands
```

## How It Works

### Claude Code CLI (Editor-Agnostic!)

**Important:** Claude Code CLI works with ANY editor! It reads from `.claude/` regardless of whether you use Neovim, VSCode, Emacs, or anything else.

When you run `claude` in a directory with a `.claude/` folder:
1. It reads `CLAUDE.md` for project context
2. It loads all `.claude/rules/*.md` files based on their `globs` patterns
3. It has access to environment variables in `.claude/settings.json`
4. The `debugging.md` rule tells it to search `docs/runbook/` when debugging

### Neovim Integration (Optional Enhancement)

The Neovim-specific files (`lua/utils/claude.lua`, `lua/plugins/claude-integration.lua`) are **optional enhancements** that make it easier to work with Claude rules and runbooks from within Neovim. They don't affect Claude Code CLI's functionality.

## Using Claude Code

### Starting Claude Code

```bash
cd ~/.config/nvim
claude
```

Or from any repo with `.claude/` setup:
```bash
cd ~/projects/your-project
claude
```

### Debugging Workflow

1. Start Claude Code: `claude`
2. Trigger runbook search by saying:
   - "debug mode"
   - "check config"
   - "investigate [issue]"
   - "why is [feature] broken"
3. Claude will:
   - Search runbooks for matching error signatures
   - Follow documented resolution steps
   - Suggest fixes based on previous solutions

### Example Session

```
$ claude
> debug mode

[Claude searches docs/runbook/ and loads relevant context]

> LSP is not attaching to my Python files

[Claude reads lsp-not-attaching.md and follows the steps]
[Runs :LspInfo, checks Mason, etc.]
[Provides diagnosis and fix]
```

## Neovim Commands

If you've loaded the optional Neovim integration:

| Command | Description |
|---------|-------------|
| `:ClaudeInfo` | Show Claude configuration (rules, runbooks) |
| `:ClaudeRunbooks` | Open runbook index |
| `:ClaudeRule <name>` | Open a specific rule (tab-complete) |
| `:ClaudeRunbook <name>` | Open a specific runbook (tab-complete) |

## Neovim Keymaps

Added via `lua/plugins/claude-integration.lua`:

| Keymap | Description |
|--------|-------------|
| `<leader>scr` | Telescope picker for Claude rules |
| `<leader>scb` | Telescope picker for runbooks |
| `<leader>scg` | Live grep through runbooks |

## Replicating Across Repositories

### Option 1: Full Terra One Structure (Recommended)

For team repositories where you want Cursor + Claude Code support:

```bash
cd ~/projects/your-repo

# Create structure
mkdir -p .cursor/rules .claude/rules docs/runbook

# Create settings
cat > .claude/settings.json << 'EOF'
{
  "environmentVariables": {
    "PROJECT_ROOT": "/path/to/project"
  }
}
EOF

# Create symlinks for shared rules
cd .claude/rules
ln -s ../../.cursor/rules/debugging.mdc debugging.md
ln -s ../../.cursor/rules/python-conventions.mdc python-conventions.md

# Copy runbook template
cp ~/.config/nvim/docs/runbook/_template.md docs/runbook/

# Create CLAUDE.md
cat > CLAUDE.md << 'EOF'
# Your Project

## Overview
Brief description...

## Architecture
Key components...

## Dependencies
External tools needed...
EOF
```

### Option 2: Claude-Only Structure (Simpler)

If you only use Claude Code (not Cursor):

```bash
cd ~/projects/your-repo

# Create structure
mkdir -p .claude/rules docs/runbook

# Create settings
cat > .claude/settings.json << 'EOF'
{
  "environmentVariables": {}
}
EOF

# Create your own rules in .claude/rules/
touch .claude/rules/debugging.md
touch .claude/rules/conventions.md

# Copy runbook template
cp ~/.config/nvim/docs/runbook/_template.md docs/runbook/

# Create CLAUDE.md
cat > CLAUDE.md << 'EOF'
# Your Project
...
EOF
```

### What to Commit

Generally, **commit everything**:
- `.claude/` - so team members benefit from rules
- `docs/runbook/` - shared knowledge base
- `CLAUDE.md` - project documentation

Only exclude `.claude/settings.json` if it contains secrets. In that case:
```bash
echo ".claude/settings.json" >> .gitignore
```

And provide a `.claude/settings.json.example`:
```json
{
  "environmentVariables": {
    "API_KEY": "your-key-here",
    "KUBECONFIG": "/path/to/readonly-kubeconfig"
  }
}
```

## Writing Effective Rules

### Rule Structure

```markdown
---
description: Brief description of when this applies
globs:
  - "**/*.py"          # Apply when these files are open
  - "tests/**"         # Can have multiple patterns
alwaysApply: false     # Or true to always load
---

# Rule Content

Your guidelines, conventions, debugging tips, etc.
```

### When to Use `alwaysApply: true`

Use for:
- Debugging procedures
- General project conventions
- Architecture overviews

Don't use for:
- Language-specific rules (use `globs` instead)
- File-type-specific conventions

### Good Rules

**Language conventions:**
```yaml
---
description: Python code style and patterns
globs: ["**/*.py"]
alwaysApply: false
---
```

**Testing guidelines:**
```yaml
---
description: Testing conventions and patterns
globs: ["tests/**/*", "**/*_test.py"]
alwaysApply: false
---
```

**Architecture/debugging:**
```yaml
---
description: System architecture and debugging
alwaysApply: true
---
```

## Writing Runbooks

### Use Cases

Document:
- **Recurring issues** you've debugged multiple times
- **Production incidents** and their resolutions
- **Common failure modes** with known fixes
- **Onboarding gotchas** for new team members

### Template Usage

1. Copy `docs/runbook/_template.md`
2. Name it descriptively: `database-connection-timeout.md`
3. Fill in all sections:
   - **Error signature**: What to grep for
   - **Root cause**: Technical explanation
   - **Resolution steps**: Concrete commands/fixes
   - **Prevention**: How to avoid in future
4. Add to index in `docs/runbook/README.md`

### Example Runbook

See:
- `docs/runbook/lsp-not-attaching.md`
- `docs/runbook/plugin-load-failure.md`

### After Debugging with Claude

When Claude helps you fix an issue, it will ask:
> "Should I document this in the runbook for future reference?"

Say **yes** if:
- The issue might recur
- The fix wasn't obvious
- It took more than a few minutes to solve
- Other team members might encounter it

Claude will automatically create the runbook entry using the template.

## Tips for Effective Use

### Start Small
1. Create basic `.claude/` structure
2. Add one rule at a time as you notice patterns
3. Document issues in runbooks as they occur
4. Gradually build up your knowledge base

### Team Collaboration
1. Share runbooks in team chat when you solve something
2. Review and update runbooks during post-mortems
3. Add to rules when you notice repeated Claude questions
4. Keep documentation close to code

### Maintenance
1. Update runbooks when fixes change
2. Archive obsolete runbooks (move to `archive/`)
3. Consolidate similar rules
4. Review rules quarterly for relevance

## Addressing IDE Objections

When someone says "You should use Cursor/VSCode":

**Response:**
> "Claude Code CLI is editor-agnostic. It reads `.claude/` and `CLAUDE.md` regardless of what editor I use. The setup works identically in Neovim, VSCode, or any other editor. I've added optional Neovim enhancements for convenience, but they're not required for Claude to work."

**Proof:**
1. Show them this works: `cd repo && claude`
2. Show the `.claude/` directory is just markdown files
3. Show that rules are loaded regardless of editor
4. If needed, demonstrate it working in both Neovim and their editor

## Resources

- Claude Code Docs: https://docs.anthropic.com/en/docs/claude-code
- Project Memory: https://docs.anthropic.com/en/docs/claude-code/memory#project-memory
- Rules for AI (Cursor): https://docs.cursor.com/context/rules-for-ai

## Troubleshooting

### Claude not loading rules
```bash
# Check directory exists
ls -la .claude/rules/

# Check file permissions
chmod 644 .claude/rules/*.md

# Verify file format (should be UTF-8)
file .claude/rules/debugging.md
```

### Runbooks not being searched
- Ensure `debugging.md` rule exists and has `alwaysApply: true`
- Check runbook files are in `docs/runbook/`
- Verify you're using trigger phrases: "debug mode", "investigate", etc.

### Neovim commands not working
```vim
" Check if module exists
:lua print(vim.inspect(package.loaded["utils.claude"]))

" Reload if needed
:lua package.loaded["utils.claude"] = nil
:lua require("utils.claude").info()

" Check for errors
:messages
```

## Next Steps

1. **Try it out**: Run `claude` and type "debug mode"
2. **Add your first rule**: Create `.claude/rules/my-patterns.md`
3. **Document an issue**: Use `_template.md` to create a runbook
4. **Replicate to another repo**: Follow the guide above
5. **Share with team**: Commit and push your setup
