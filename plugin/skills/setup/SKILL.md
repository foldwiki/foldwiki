---
name: setup
description: Prepare an Obsidian vault or a folder of Markdown notes for Foldwiki. Use when the user says "set up Foldwiki", asks to get started with it, asks to fold an inbox in a vault that has no "Foldwiki Rules.md" note yet, or says "update Foldwiki".
---

# Set up Foldwiki

Goal: agree where things live, then write one short rules note. Never move, rename, edit or delete an existing note during setup.

## 1. Find the vault

Work only in the folder the user connected. A folder that contains `.obsidian` is an Obsidian vault; a plain folder of `.md` files works too. If no folder is connected, ask the user to connect their vault folder and stop. An empty folder is fine: this may be someone's first notes folder, so propose the defaults and keep words like vault, Markdown and wikilink out of your messages. If `Foldwiki Rules.md` already exists at the top of the vault, say Foldwiki is already set up, show its settings, and ask what to change.

## 2. Look before asking

List folder and file names; do not read the notes' contents yet. Work out:

- **Inbox:** where unsorted captures land. Common names: Inbox, 00 Inbox, Capture, Clippings, raw. Notes may also sit loose at the top of the vault.
- **Notes:** where finished notes live. This can be the whole vault.
- **Archive:** where processed captures go.
- **People:** one note per person, if the user keeps such notes. Default `People`.
- **Projects:** one note per project, for work or home. Default `Projects`.
- **To-dos:** the one note that collects open tasks. Default `To-dos.md`.
- **Link style:** read `useMarkdownLinks` in `.obsidian/app.json`. Missing or `false` means `[[wikilinks]]`; `true` means Markdown links. Do not edit anything in `.obsidian`.
- **Properties in use:** open at most five finished notes and see which properties they already share.

## 3. Propose

Show the setup in a small table (setting, value, why) and ask for a yes or changes. Reuse the user's own folders and property names. Suggest a new folder only for a role nothing fills; defaults are `Inbox`, `Notes`, `People`, `Projects`, `Archive` and the note `To-dos.md`. The user can turn People, Projects or To-dos off; write `off` for that line. Also ask which folders are private. Skip private folders completely: do not open, list, search or link to their notes.

Wait for the answer. Create nothing before it.

## 4. Write the rules note

After a yes, create any missing folders and write `Foldwiki Rules.md` at the top of the vault:

```markdown
# Foldwiki Rules

Edit this note any time. Foldwiki reads it before every run.

- Inbox: Inbox
- Notes: Notes
- People: People
- Projects: Projects
- To-dos: To-dos.md
- Archive: Archive
- Private folders (never opened): none
- Link style: wikilinks
- Properties on new notes: summary, related
- Notes per run: 15

## My own rules

- (Write anything here, for example "keep book notes in Notes/Books".)
```

Fill in the agreed values. End by telling the user, in one or two sentences, what was created and that they can now throw anything in by saying "drop this" followed by the text, and sort it by saying "fold my inbox".

## Updating Foldwiki

Only when the user asks for an update. This changes Foldwiki itself, never their notes.

1. Find how it was installed. If the `claude` command exists and `claude plugin list` shows `foldwiki@foldwiki`, run `claude plugin marketplace update foldwiki`, then `claude plugin update foldwiki@foldwiki`.
2. Otherwise it was copied: folders starting with `foldwiki-` in the user's Claude skills folder (`~/.claude/skills`). Download https://github.com/foldwiki/foldwiki to a temporary folder and compare its `plugin/skills` folders with the copies. If nothing differs, say it is up to date and stop. Otherwise say in plain words what is new and wait for a yes. Then move the old `foldwiki-` folders into a dated backup folder outside the skills folder, and copy the new ones in with the same `foldwiki-` prefix. Touch no other skill.
3. Say what changed, and that a new conversation will use it.
