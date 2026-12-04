# Setup Guide

Get the workflow running in a repository. Takes about 20 minutes, plus writing the BRD.

## 1. Prerequisites

- **Claude Code** installed and signed in. Install it with `npm install -g @anthropic-ai/claude-code`
  (or the native installer from the official Claude Code docs), then run `claude` once to sign in.
- **git** and **bash** (macOS, Linux, or WSL/Git Bash on Windows).
- A git repository for the project.

## 2. Copy the templates into your repo

From the root of your project:

```bash
KIT=/path/to/dev-workflow-kit

cp -R "$KIT/templates/.claude" .            # skills, hook, settings
cp -n "$KIT/templates/CLAUDE.md" .          # -n: won't overwrite an existing CLAUDE.md
mkdir -p docs specs
cp -n "$KIT/templates/docs/brd.md" docs/
chmod +x .claude/hooks/block-main-edits.sh
```

If your repo already has a `.claude/settings.json`, don't overwrite it: merge the `PreToolUse`
block from the kit’s `templates/.claude/settings.json` into yours.

Result:

```
your-repo/
├── CLAUDE.md
├── docs/brd.md
├── specs/                         # filled by the workflow
└── .claude/
    ├── settings.json              # registers the hook
    ├── hooks/block-main-edits.sh
    └── skills/
        ├── architecture/SKILL.md
        ├── features/SKILL.md
        ├── spec/SKILL.md
        ├── test-plan/SKILL.md
        ├── feature-plan/SKILL.md
        ├── verify/SKILL.md
        └── commit-message/SKILL.md
```

## 3. Fill in CLAUDE.md

Open `CLAUDE.md` and replace every `[bracketed]` placeholder. The **Stack & infrastructure** and
**Users, roles and data scoping** sections are required: `/architecture` stops and asks if they’re
missing. Delete any section that doesn’t apply. Keep it short and specific.

## 4. Write the BRD

Fill `docs/brd.md` with the requirements. Concrete requirements mean fewer interview questions later.
For an existing project, describe the current product plus what’s being added.

## 5. Commit the setup

Commit on a branch, so the hook doesn’t block you later:

```bash
git checkout -b chore/claude-workflow
git add CLAUDE.md docs/brd.md .claude/
git commit -m "📝 docs: add Claude Code workflow (skills, hook, CLAUDE.md)"
```

Do **not** commit `.claude/settings.local.json`: it holds personal settings. Add it to `.gitignore`.

## 6. Check it works

Start Claude Code in the repo with `claude`, then:

1. **Skills are found:** type `/` and check that `architecture`, `features`, `spec`, `test-plan`,
   `feature-plan` and `verify` are listed.
2. **The hook blocks main:** run `git checkout main`, ask Claude to add a comment to any file, and
   check it’s refused with “BLOCKED: the repo is on 'main'”. Switch back to your branch.
3. **CLAUDE.md is read:** ask “what’s the test command for this project?”. It should answer from
   CLAUDE.md without searching.

## 7. Run the project setup (once)

```
/architecture
/features
```

Review `specs/architecture.md` and `specs/features.md` with the team before starting features.
These are the shared design and backlog; edit them when scope changes.

## 8. Build your first feature

```
/spec F01  →  /test-plan <name>  →  /feature-plan F01  →  implement  →  /verify <name>  →  /code-review  →  PR
```

See `cheat-sheet.md` for what each step expects from you.

## Troubleshooting

| Problem | Cause and fix |
|---|---|
| A skill doesn’t appear under `/` | The folder must be `.claude/skills/<name>/SKILL.md` with `name:` in the front matter. Restart Claude Code. |
| The hook never blocks | Check `chmod +x` on the script and that `settings.json` has the `PreToolUse` entry. Run `/hooks` in Claude Code to see registered hooks. |
| The hook blocks a file outside the repo | Expected: it checks the branch of the repo Claude was started in. Start Claude Code elsewhere for unrelated files. |
| `/verify` runs the wrong commands | It uses the Commands section of CLAUDE.md. Fix them there. |
