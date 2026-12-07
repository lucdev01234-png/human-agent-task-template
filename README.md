# Shared workspace for people and AI agents: a task template
# Task template for people and AI agents

A short Markdown template for work shared between people and AI coding agents. Works in GitHub Issues, GitLab, Linear or a plain file.

## Template

```markdown
## Goal
What should be true when this is finished?

## Constraints
What must not change?

## Already tried
What failed, and why?

## Decisions
What did we choose, and why?

## Done when
- [ ] A check the agent can run
- [ ] A person has reviewed the diff

## Owner
Person:
Agent:
Access: branch only, no deploy
```

## Rules for parallel agents

- One task, one branch, one worktree or clone.
- No `git stash`: linked worktrees share it. Use WIP commits.
- Ignored files such as `.env` are not copied to a new worktree. Use a limited key, not a personal one.
- The agent reports that its run is finished. A person decides that the task is done.

## Example

[`examples/stash-trap.sh`](examples/stash-trap.sh) shows how one worktree can pop another worktree's stash. Run it with `bash examples/stash-trap.sh`. It works in a new temporary folder.

## About

Maintained by someone who works on content for [Sharkly](https://sharkly.ai). The template does not need Sharkly. Drafted with AI help.
