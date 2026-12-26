---
name: commit
description: Commit the current work as clean, professional git commits, with related files grouped together. Use when the user asks to commit, to split changes into commits, or to write a commit message.
---

# Commit

Turn the working tree into a short series of commits, each holding **one logical change**. Someone reading the log should understand each commit on its own, and reverting one should undo exactly one thing.

## 1. Look

Run `git status --short`, `git diff`, `git diff --staged` and `git log --oneline -10`. Read untracked files too, since `git diff` leaves them out.

- **Branch:** check the current branch against the project's branching rule. If it's `main` and the exception doesn't clearly apply, create a branch before committing.
- **Already staged:** the user chose those files on purpose. Commit them as their own group, unless they asked for everything to be regrouped.
- **Leave out:** secrets, credentials, `.env` files, debug leftovers and build output. Tell the user what was left out and why.
- **Unknown changes:** if a change isn't from this session and its purpose isn't clear from the diff, ask about it instead of inventing a reason.

## 2. Group

Group by **purpose**, not by folder or file type.

- Files that need each other go together: a feature with its config, tests and docs.
- Unrelated changes are split, even when they are small.
- A refactor or formatting pass is separate from a behaviour change.
- A lockfile goes with the dependency change that caused it. A plain update of dependencies is its own commit.
- Order the commits so that the project works after each one.

One commit is fine when everything serves one purpose. Don't split just to have more commits.

When one file holds changes for two groups, split it by hunk. `git add -p` is interactive, so use a patch: save `git diff -- <file>` to a temporary file outside the repo, delete the hunks that belong to the other group, then run `git apply --cached --recount <patch>`.

## 3. Write the message

Use the project's convention if it documents one or its history clearly follows one. Otherwise use Conventional Commits:

```
<type>(<scope>): <summary>

<body>
```

- **Type:** `feat`, `fix`, `refactor`, `perf`, `style`, `docs`, `test`, `build`, `ci` or `chore`.
- **Scope:** the part of the project affected, such as `lsp`. Leave it out when nothing fits.
- **Summary:** imperative ("add", not "added"), lowercase, no full stop, 72 characters at most for the whole line. Name the actual change: `fix(lsp): stop vtsls from starting when disabled`, not `fix: update config`.
- **Body:** say **why** the change was needed, and mention anything surprising. Wrap at 72 characters. Skip it when the summary already says everything.
- **Breaking change:** add `!` before the colon and explain it in a `BREAKING CHANGE:` footer.

Only claim what the diff shows.

## 4. Commit

Show the user the plan first: one line per commit with its message and files. Then carry on without waiting, unless something in step 1 needs an answer.

For each group:

1. Stage its files by name. Never use `git add .` or `git add -A`.
2. Check `git diff --staged --stat` to confirm that only this group is staged.
3. Run `git commit` as its own command, so the user can review each commit in its permission prompt.

If a hook fails, fix the cause and commit again. Never skip hooks with `--no-verify`.

Don't push, amend or rewrite existing commits unless the user asks.

## 5. Report

Show `git log --oneline` for the new commits and list anything left uncommitted, with the reason.
