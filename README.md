# Foldwiki

**Throw it all in: work, people, projects, half-ideas. Claude finds each one a place in Obsidian, and you say yes before anything moves.**

[See it fold an inbox](https://foldwiki.github.io)

You save clippings, highlights and half-thoughts all week. Foldwiki teaches Claude to sort them with you: it reads the inbox, finds the notes each capture belongs to, and shows you a plan. Say yes and it does the filing. Say "undo the last fold" and your notes go back to how they were.

One capture can hold several things. "Nora moved lessons to Thursdays, I owe her a songbook, kitchen will be pale yellow" becomes a line on Nora's note, a line on the kitchen project and a task in your to-dos.

It works in the Claude desktop app, so you can use it without a terminal, Python or any code.

## What a run looks like

You say **"fold my inbox"**. Claude answers with a plan:

| # | Capture | Action | Goes to | Why |
|---|---|---|---|---|
| 1 | `Untitled 14` | Merge | `Spaced repetition` | Podcast claims about the daily card cap. They disagree with your note. |
| 2 | `balcony` | Merge | `Garden plan` | Basil can go outside from May; mint needs its own pot. |
| 3 | `2026-11-03 clip` | New | `Let folders emerge like desire paths` | No note covers this idea yet. |
| 4 | `shopping` | Ask | Stays in the inbox | The date has passed. Archive it? |

> Nothing has changed yet. Say yes to apply all of it, or tell me which rows to change.

This is shortened from a real run on the [sample vault](sample-vault) in this repository.

## What it promises

- **You see the plan first.** No file changes until you approve it.
- **Nothing is deleted.** Processed captures move to an archive folder with their text unchanged.
- **Your words stay.** Foldwiki adds to your notes and does not rewrite them.
- **Disagreements are shown.** When a capture contradicts a note, you get both sides with their sources.
- **You can undo a run.** Each run saves copies of the notes it changes, plus a receipt you can read.

These are instructions that Claude follows. They are tested, but an AI can still make mistakes, so keep a backup of your vault as you would with any tool that edits files.

## Install

**The easy way:** copy the note in [START.md](START.md), paste it into Claude Code (the Code tab of the desktop app works) and approve the steps. Claude installs the plugin and sets up your folder, or makes one if you have none.

**By hand:**

You need the [Claude desktop app](https://claude.com/download) on a paid Claude plan, because working with a folder on your computer uses Cowork, and a folder of Markdown notes. Obsidian is optional but recommended.

1. In Claude, open **Customize > Plugins** (or **Plugins** in the sidebar).
2. Choose **Add > Add marketplace** and enter `foldwiki/foldwiki`.
3. Add the **Foldwiki** plugin.
4. Start a conversation, connect your vault folder, and say **"set up Foldwiki"**.

**First time?** Download the [sample vault](sample-vault) and try it there before using your own notes.

<details>
<summary>Using Claude Code instead</summary>

```bash
claude plugin marketplace add foldwiki/foldwiki
claude plugin install foldwiki@foldwiki
```

Then start `claude` in your vault folder.
</details>

## Use

| Say | What happens |
|---|---|
| "Set up Foldwiki" | Claude looks at your folders, suggests settings and writes one note, `Foldwiki Rules.md`. Your notes are not moved. |
| "Drop this: ..." | Your text is saved to the inbox, word for word. |
| "Fold my inbox" | You get a plan, then the changes after your yes. |
| "Break this into notes" (with a PDF or document) | One note per idea, with page numbers and links, after your yes. |
| "What do I know about...?", "Get me ready for my exam", "What is still open?" | An answer from your own notes, naming each one. Nothing is changed. |
| "Update Foldwiki" | Claude fetches the newest version. Your notes are not touched. |
| "Undo the last fold" | Notes and captures go back. Claude asks first about anything you edited since. |

You can also save things without opening Claude: the [bookmark on our website](https://foldwiki.github.io/#ways) or the [Obsidian Web Clipper](https://obsidian.md/clipper), both into a folder called Inbox.

To-dos are lines in one note. Foldwiki does not send reminders.

Edit `Foldwiki Rules.md` whenever you like. That is where you name private folders, which Foldwiki is told never to open, and add rules such as "keep book notes in Notes/Books".

## Privacy

Foldwiki collects nothing and connects to nothing. Your files stay in your folder. The notes Claude opens are processed by Claude under your own account and its privacy settings, so list anything you want left alone as a private folder.

## Questions and problems

Open an issue in this repository. Please leave private note contents out of it.

## License

MIT. Foldwiki is an independent project, not affiliated with Obsidian or Anthropic.
