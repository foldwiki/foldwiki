---
name: undo
description: Reverse a Foldwiki run, putting notes and captures back as they were. Use when the user says "undo the last fold", "put my notes back", or is unhappy with what a fold changed.
---

# Undo a fold

Each run left a receipt in `Foldwiki/Runs/<date>/receipt.md` and copies of the notes it changed in `before/`.

## 1. Find the run

Use the run the user names, otherwise the newest receipt with `Status: applied`. If there is none, say so and stop.

## 2. Check for later edits

For each note the run changed or created, compare it with what the run would have left: the `before/` copy plus the additions described in the receipt, or the new note as written. If it holds anything else, the user or a later run edited it. List those notes and ask, for each, whether to restore it anyway or leave it.

## 3. Show what will happen

List the notes that go back to their earlier version, the captures that return to the inbox, and the new notes that will be set aside. Wait for a yes.

## 4. Put things back

Use simple file steps, one kind at a time (copy, then edit, then move), so each is easy to read if the app asks the user to allow it. The user may never have used a terminal: do not hand them commands to run. If a step is refused, stop, say in plain words what is done and what is not, and offer to continue.

1. Copy each changed note into the run folder's `after/` folder, then restore the version from `before/`.
2. Move each new note into `after/`. Do not delete it.
3. Move each capture from the archive back to its original path. If a file is already there, keep both and say so.
4. In the receipt, change the status line to `Status: undone YYYY-MM-DD HH:MM`.

Compare every restored note with its `before/` copy; they must match exactly. Tell the user what was put back and what, if anything, was left alone.
