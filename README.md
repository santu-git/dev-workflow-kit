# Dev Workflow Kit

Everything the team needs to adopt the AI-assisted development workflow with Claude Code.

| Document | Use it to… |
|---|---|
| [cheat-sheet.md](cheat-sheet.md) | Look up the steps and commands while you work |
| [setup-guide.md](setup-guide.md) | Set the workflow up in a repository |
| [skill-templates.md](skill-templates.md) | Understand and customize the skills |

## Contents

```
dev-workflow-kit/
├── README.md
├── cheat-sheet.md
├── setup-guide.md
├── skill-templates.md
└── templates/                    # copy into your repo (see setup-guide.md)
    ├── CLAUDE.md                 # project rules template
    ├── docs/brd.md               # requirements template
    └── .claude/
        ├── settings.json         # registers the hook
        ├── hooks/block-main-edits.sh
        └── skills/
            ├── architecture/  features/  spec/
            ├── test-plan/  feature-plan/  verify/
            └── commit-message/
```

## The workflow in one line

Once per project `/architecture` → `/features`, then per feature
`/spec` → `/test-plan` → `/feature-plan` → implement → `/verify` → `/code-review` → PR.

Questions: [name] in [channel].
