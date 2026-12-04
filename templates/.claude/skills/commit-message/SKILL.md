---
name: commit-message
description: Create a commit message by analyzing git diffs
model: sonnet
allowed-tools: Bash(git status:*), Bash(git diff --staged), Bash(git commit:*)
---

## Context:

- Current git status: !`git status`
- Current git diff: !`git diff --staged`

Analyze the staged git changes above and create a commit message. Use present tense and explain "why" something has changed, not just "what" has changed.

## Commit types with emojis:
Only use the following emojis:

- ✨ `feat:` - New feature
- 🐛 `fix:` - Bug fix
- 🔨 `refactor:` - Refactoring code
- 📝 `docs:` - Documentation
- 🎨 `style:` - Styling/formatting
- ✅ `test:` - Tests
- ⚡ `perf:` - Performance

## Format:

```
<emoji> <type>: <concise_description>
<optional_body_explaining_why>
```

## Output:

1. Show a summary of the changes currently staged
2. Propose a commit message with the appropriate emoji
3. Ask for confirmation before committing

DO NOT auto-commit — wait for user approval, and only commit if the user says so.
