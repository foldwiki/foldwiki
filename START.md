# Start here

Copy everything in the box, paste it into Claude Code (the **Code** tab of the Claude desktop app, or the terminal) and approve the steps it asks about.

```text
Please install Foldwiki for me and set it up. It is a free, open-source Claude plugin that sorts my loose notes: https://github.com/foldwiki/foldwiki

I am not technical. Do the steps yourself, and before each permission tell me in one plain sentence what it is for.

1. Install the plugin by running these two commands:
   claude plugin marketplace add foldwiki/foldwiki
   claude plugin install foldwiki@foldwiki
   If there is no "claude" command on this computer, download the repository instead and copy each folder inside plugin/skills to my personal Claude skills folder (~/.claude/skills), adding "foldwiki-" to the start of its name. Do not overwrite anything that is already there.
2. Find my notes. Obsidian keeps a list of its vaults in a file called obsidian.json in its settings folder. Look there first, then for folders that contain ".obsidian" in my Documents folder. Look at names only and do not open any notes. Then ask me which folder to use. Always include the choice of a new, empty folder called "My Notes" in Documents, so I can try Foldwiki without touching the notes I have. Create it only after I say yes.
3. Read the plugin's setup skill (skills/setup/SKILL.md, in the folder where the plugin was installed) and follow it for that folder.
4. Finish by telling me how to open that folder next time (a new session in the Code tab of the desktop app if I am using the app; the terminal only if I am already in one), and what I can say: "drop this", "fold my inbox", "what do I know about...", "undo the last fold" and "update Foldwiki".
```

Nothing in your notes changes during this. Setup adds one note, `Foldwiki Rules.md`, and any folders you agree to.
