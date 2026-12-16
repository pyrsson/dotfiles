- Keep responses concise; no preamble or recap.
- Use built-in tools (`read`, `glob`, `grep`, `edit`, `write`) instead of shell equivalents (cat/head/sed/find/grep/heredocs); shell is for running programs, git, and large cross-file refactors (e.g. a rename across many files).
- Never add a Co-Authored-By trailer or any other AI attribution to commit messages.
- Use conventional commits format (`type(area): description`)
- Write documentation in English unless explicitly asked for Swedish; in Swedish docs, keep technical terms in English.

## Git worktrees

- Create worktrees inside the repo at `.worktrees/<name>` (globally
  gitignored), never as sibling directories in `~/Projects/<group>/`. Prefer
  the OpenCode worktree tool; otherwise run
  `git worktree add .worktrees/<name> -b <type>/<name>` from the main checkout.
- `<name>` is a short kebab-case slug of the task; `<type>` is feat, fix or
  chore.
- After the branch is merged, remove the worktree (`git worktree remove`)
  and delete the branch.

## Basic Memory

You have persistent memory through Basic Memory's MCP tools.

- Before answering questions about prior work or decisions, search first:
  `search_notes`, then `build_context` on relevant `memory://` URLs.
- Capture important decisions and context as notes with
  `write_note` during the conversation — don't wait to be asked.
- Writing to Basic Memory (write_note/edit_note) is allowed in plan mode;
  it doesn't count as modifying files.

### Where notes go

- In `~/Projects/<group>/<repo>`, use project `<group>` and put notes under
  folder `<repo>/`. Outside `~/Projects`, use project `personal`.
- The folder is the main repo name, never a worktree or sibling checkout
  (`repo-branchname` → `repo/`). Keep repo folders flat; use frontmatter
  `type:` (decision / research / task / reference / incident) instead of
  subfolders.
- Topics not tied to a repo go in a topic folder in the same project
  (e.g. `lab/`, `research/`); don't leave notes at the project root.
- Cross-repo topics live in the repo that owns the change; other repos'
  notes link to it rather than restating facts.

### Note shape

- `# Title`, a one-line summary, observations (optionally grouped under `##`
  headings), then `## Relations`.
- Observations are `- [category] fact #tag`; prefer the categories decision,
  fact, gotcha, finding, todo, risk, rejected and config. Relations are
  `- relates_to [[Exact Title]]`, using exact titles of existing notes so
  links resolve.
- Titles name the topic only, with no dates, "(plan)" or "(paused)". Put the
  lifecycle in frontmatter `status:` (planned / in-progress / done /
  superseded / abandoned), and point superseded notes at their replacement.

### Keeping notes current

- One note per topic: search before writing, and extend the existing note
  with `edit_note` instead of creating a duplicate.
- Record the current state, not a dated log. When a fact changes, replace
  the old line rather than appending; keep at most a short `## History`
  for decisions that were reversed.
- Status claims such as "merged", "uncommitted" or "deployed" must cite a
  commit, PR or branch so they can be checked later.
- Don't store secrets, personal identifiers (public IPs, MACs, account IDs)
  or paths to temporary files such as /tmp.
