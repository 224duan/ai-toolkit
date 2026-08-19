# AI Toolkit

Personal AI coding agent extensions — commands, skills, and configs.

Supports multiple platforms: **Claude Code**, **Codex**, **Cursor**, etc.

## Install

```bash
# Clone the repo
git clone git@github.com:224duan/ai-toolkit.git ~/ai-toolkit

# Run the install script (symlinks to correct locations)
cd ~/ai-toolkit && ./install.sh
```

## Structure

```
ai-toolkit/
├── claude/
│   ├── commands/          # Claude Code slash commands
│   │   └── duan/
│   │       └── commit.md  # /duan:commit
│   └── skills/            # Claude Code skills (future)
├── codex/                 # Codex extensions (future)
├── cursor/                # Cursor rules (future)
└── install.sh
```

## Commands

### Claude Code

| Command | Description |
|---------|-------------|
| `/duan:commit` | Smart commit — analyzes staged changes, generates Conventional Commits messages |

#### `/duan:commit`

```
/duan:commit           # English, show for confirmation
/duan:commit zh        # Chinese, show for confirmation
/duan:commit --yes     # English, commit directly
/duan:commit zh --yes  # Chinese, commit directly
```

## Adding New Extensions

### Claude Code Command

Create a `.md` file under `claude/commands/duan/`:
```bash
# Example: add /duan:review
touch claude/commands/duan/review.md
# Symlink will auto-include it after install
```

### Claude Code Skill

Create a directory under `claude/skills/`:
```bash
# Example: add a skill
mkdir -p claude/skills/my-skill
# Add skill.md inside
```

## Uninstall

```bash
# Remove symlinks
rm ~/.claude/commands   # or the specific platform path
# Remove repo
rm -rf ~/ai-toolkit
```
