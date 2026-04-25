# 🏕️ Level 01 — Base Camp

> *Every expedition starts somewhere. This is yours.*

**Goal:** Get this repo onto your laptop, find your way around it, and prove you're standing in the right spot.

**Time:** ~10 minutes
**Win condition:** `bash check.sh` shows you all green ✅

---

## 🎯 You're Here

By the end of this level, you'll be able to:

- Open a terminal and not feel scared
- Get a copy of any GitHub repo onto your laptop
- Tell where you are in your computer's filesystem
- See what files exist around you
- Ask Git "what's the situation?"

---

## 🛠️ The Quest

### Step 1 — Open your terminal

On a **Mac**: press `Cmd + Space`, type "Terminal", hit Enter.

You'll see a black (or white) window with text and a blinking cursor. That's your terminal.

### Step 2 — Make a home for your code

```bash
mkdir -p ~/code
cd ~/code
```

> ⚠️ **Don't put repos on Desktop.** On Macs, Desktop is auto-synced to iCloud, which corrupts Git's hidden files. Use `~/code` instead.

### Step 3 — Clone this repo

```bash
git clone https://github.com/Rabbithole-llc/git-jungle.git
cd git-jungle
```

### Step 4 — Confirm where you are

```bash
pwd
ls
```

You should see folders for Levels 01, 02, etc. and some `.md` files.

### Step 5 — Ask Git what's going on

```bash
git status
```

You should see:

```
On branch main
Your branch is up to date with 'origin/main'.
nothing to commit, working tree clean
```

Translated:
- **"On branch main"** → You're on the main branch
- **"Up to date with 'origin/main'"** → Your laptop matches GitHub ✅
- **"Working tree clean"** → You haven't changed anything yet

> 🌿 `git status` is your most-used Git command. Run it constantly.

### Step 6 — Run the level checker

```bash
bash 01-base-camp/check.sh
```

Green checks? You won.

---

## ⚠️ Common Confusions

<details>
<summary><b>What's the <code>~</code> symbol?</b></summary>

`~` is shorthand for your home folder. On a Mac, `~` = `/Users/yourname`.

The cardinal directions:
- `~` = home folder
- `.` = the folder I'm in right now
- `..` = the folder one level up
- `/` = the root of the entire filesystem
</details>

<details>
<summary><b>Why not put my repos on Desktop?</b></summary>

iCloud auto-syncs Desktop and fights with Git's hidden files. The result: corrupted `.git` folders, lost commits. `~/code` doesn't have this problem.
</details>

<details>
<summary><b>What does <code>ls</code> show?</b></summary>

Just the names of files and folders in your current spot. Use `ls -la` if you need to see hidden files (like `.gitignore`), but plain `ls` is fine 99% of the time.
</details>

---

## ✅ Win Condition

- ✅ You can navigate to `~/code/git-jungle`
- ✅ `git status` shows "working tree clean"
- ✅ `bash 01-base-camp/check.sh` shows all green

---

## 🌍 Why this matters

Every coding job, every open-source contribution, every AI-built side project — all of it starts with `git clone`. You just did the thing professionals do every day.

The bigger lesson: **your laptop and GitHub are two separate copies of the same project.** Most beginner pain comes from forgetting that. Keep them in sync and 80% of confusion disappears.

---

## 🧭 Next

You made it. Trail keeps going.

**[👉 Level 02 — First Tracks](../02-first-tracks/README.md)** *(coming soon)*

🌿
