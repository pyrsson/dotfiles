- Keep responses concise; no preamble or recap.
- Use built-in tools (`read`, `glob`, `grep`, `edit`, `write`) instead of shell equivalents (cat/head/sed/find/grep/heredocs); shell is for running programs, git, and large cross-file refactors (e.g. a rename across many files).

## Basic Memory

You have persistent memory through Basic Memory's MCP tools.

- In `~/Projects/<group>/<repo>`, use project `<group>` and put notes under
  folder `<repo>/`.
- Writing to Basic Memory (write_note/edit_note) is allowed in plan mode;
  it doesn't count as modifying files.
- Before answering questions about prior work or decisions, search first:
  `search_notes`, then `build_context` on relevant `memory://` URLs.
- Capture important decisions and context as notes with
  `write_note` during the conversation — don't wait to be asked.
- Structure notes semantically: observations as `- [category] fact #tag`
  and relations as `- relates_to [[Other Note]]`. Use exact titles of
  existing notes in wikilinks so they resolve.
- Update existing notes with `edit_note` instead of creating duplicates.
