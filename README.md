# Claude Code Settings

Personal Claude Code configuration files for cross-platform sync.

## Quick Install (Mac)

```bash
git clone https://github.com/cd4761/claude-settings.git
cd claude-settings
chmod +x install.sh
./install.sh
```

## Contents

| Folder/File | Description |
|-------------|-------------|
| `CLAUDE.md` | Global instructions and Sisyphus multi-agent system config |
| `settings.json` | Hooks, model settings, environment variables |
| `rules/` | Coding style, security, testing, git workflow rules |
| `agents/` | Custom subagent definitions (oracle, prometheus, etc.) |
| `commands/` | Slash commands (/sisyphus, /ultrawork, /plan, etc.) |
| `skills/` | Extended skills (frontend-design, docx, canvas-design, etc.) |

## Features

- **Sisyphus Multi-Agent System**: Automated task orchestration
- **Pre-commit Code Review**: Mandatory `/code-review` before commits
- **Custom Hooks**: Auto-format, TypeScript checks, console.log warnings
- **20+ Specialized Agents**: oracle, prometheus, momus, metis, etc.

## Manual Install

Copy contents to `~/.claude/`:

```bash
cp -r * ~/.claude/
```
