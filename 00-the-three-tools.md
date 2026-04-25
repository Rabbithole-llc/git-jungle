# 🌅 Level 00 — The Three Tools

> *Before you swing a machete, know which one you're holding.*

**Read time:** ~5 minutes
**No exercises.** This is just the mental model. We'll use it every level after this.

---

## The big idea

Git has **three tools**, each for a different job. Most tutorials pick one and ignore the others. That's why people stay confused.

Pros use all three, fluidly:

> 🔪 **Terminal** = the language
> 🔍 **Desktop GUI** = the magnifying glass
> 🏛️ **GitHub.com** = the meeting room

---

## 🔪 The Terminal — for surgical work

The terminal is the black-screen-with-text app on your computer. On a Mac, it's called **Terminal** (built in).

**Use the terminal when:**

- Daily Git: `commit`, `push`, `pull`, `branch`
- Something broke and you need to recover
- You're working with **Claude Code** — it lives in the terminal, stay there with it
- You want to *understand* what's happening, not just click buttons

The terminal teaches you the **model**. GUIs teach you the **buttons**. If you only learn the buttons, you'll be helpless the moment something unfamiliar happens.

**Hard rule:** When something is broken or weird, go to the terminal. Always.

---

## 🔍 GitHub Desktop / VS Code — for visual work

[GitHub Desktop](https://desktop.github.com/) is a free app that shows your repo in a friendly window. VS Code (the code editor) has the same thing built in.

**Use the GUI when:**

- You want to **review your changes line-by-line before committing.** This is the killer use case. Humans catch mistakes far better in a colorized side-by-side diff than in terminal text.
- You want to commit only *some* of the changes in a file
- You're scrolling through history to find when a file changed

**Hard rule:** Before every commit, look at your changes in a visual diff. The GUI makes this painless.

---

## 🏛️ GitHub.com — for collaboration

The website. github.com.

**Use GitHub.com when:**

- You're opening, reviewing, or merging a **pull request**
- You're commenting on someone's code (or your own)
- You're managing the repo: settings, permissions, branch protection

GitHub.com is where **collaboration lives**. The meeting room.

---

## 🎯 The pro pattern: all three, fluidly

A real workflow:

1. 🔪 **Terminal:** Create a branch → make changes (often with Claude Code)
2. 🔍 **Desktop / VS Code:** *Visually* review the diff before committing
3. 🔪 **Terminal:** Commit and push
4. 🏛️ **GitHub.com:** Open a PR → self-review → merge
5. 🔪 **Terminal:** `git pull` to sync your laptop with the merge

**Surgical fixes** → terminal.
**Daily UI** → GUI.
**PRs and review** → GitHub.com.

Three tools. Three jobs. No more, no less.

---

## 🤖 Working with AI: the Claude Code exception

When **Claude Code** (or Cursor, or any AI coding tool) is editing your files, *stay in the terminal* even for routine commits. Claude Code is already there. Bouncing to a GUI mid-task is wasteful context-switching.

**Never let an AI commit code you haven't reviewed.** This is the most important habit in this course.

---

## ✅ Mental model check

Ready for Level 01 when you can answer without looking:

1. What's the terminal good for?
2. What's the GUI good for?
3. What's GitHub.com good for?
4. Which tool when something is broken?
5. What do you do before every commit?

If those land, you've got it.

---

**[👉 Level 01 — Base Camp](./01-base-camp/README.md)**
