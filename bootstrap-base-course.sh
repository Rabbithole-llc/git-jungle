#!/bin/bash
# bootstrap-base-course.sh
#
# This is the one-shot script JRP runs to finish Session 1's unshipped work.
# It creates all the base course files (README, Level 00, Level 01, check.sh, etc.)
# that we built in Session 1 but never landed in the repo.
#
# USAGE:
#   1. cd ~/code/git-jungle
#   2. git switch main && git pull
#   3. git switch -c feat/base-course-content
#   4. bash bootstrap-base-course.sh
#   5. git status  (to see what was created)
#   6. git add . && git commit -m "feat: ship base course — README, Level 00, Level 01, check.sh"
#   7. git push -u origin feat/base-course-content
#   8. Open PR on GitHub, squash-merge
#   9. git switch main && git pull

set -e

echo "🌴 Bootstrapping base course content for git-jungle..."
echo ""

# Confirm we're in the right place
if [[ ! -d ".git" ]]; then
  echo "❌ Error: this doesn't look like a git repo. cd into ~/code/git-jungle first."
  exit 1
fi

REPO_NAME=$(basename "$(git rev-parse --show-toplevel)")
if [[ "$REPO_NAME" != "git-jungle" ]]; then
  echo "⚠️  Warning: this repo is named '$REPO_NAME', not 'git-jungle'."
  echo "   Continuing anyway. Press Ctrl+C to abort if this is wrong."
  sleep 2
fi

# 1. Replace README
echo "📝 Creating README.md..."
cat > README.md << 'JUNGLE_README_EOF'
# 🌴 Git Jungle

> **Git for AI-era builders.** Learn the version control fundamentals you need to actually ship the things you vibe code.

---

## You're here because

You can prompt. You can vibe code. Claude Code, Cursor, Lovable, v0 — you've seen the magic. But every time you try to ship something, you hit a wall:

- "I made changes and I don't know how to save them."
- "I broke something and I don't know how to undo it."
- "My cofounder edited the same file and now there's a conflict."
- "I merged something on GitHub but my laptop doesn't show the changes."
- *"Why is the merge button locked?"*

That wall has a name. It's called **Git**. And it's the difference between *"I made a thing on my laptop"* and *"I shipped a thing to the world."*

This course teaches you Git the way you should have been taught it: **playing through it, not reading about it.**

---

## 🎮 Two ways to play

**🌐 The Playground** *(coming soon at git-jungle.vercel.app)*
A neon-jungle web simulator. Type Git commands, watch branches grow, complete lessons. No download. Pure browser.

**📁 The Real Quest** *(this repo)*
The graduation. Clone this repo, play through Levels 1-8, and beat the Final Boss with a real GitHub PR. Your name goes in `JUNGLE-GUIDES.md` for the world to see.

The playground teaches the concepts. This repo teaches you to ship. Do both.

---

## ⚠️ Read this first or suffer

The single biggest reason vibe coders get stuck with Git isn't bad commands. It's this:

> **Your laptop and GitHub are two separate copies of your project.** When they get out of sync, everything feels broken. Files vanish. Commits don't appear. Merges fail mysteriously. Most of the pain you'll feel as a beginner is *desync* — your laptop and the cloud disagreeing about reality.

The fix is one command: `git pull`. Run it before you start work. Run it after you merge a PR. Run it any time things feel weird.

You'll forget this rule three times before it sticks. We'll forgive you twice.

---

## 🗺️ The Map

| | Level | What You'll Learn |
|---|---|---|
| 🌅 | **00 — The Three Tools** | The mental model: terminal, GUI, GitHub.com |
| 🏕️ | **01 — Base Camp** | Clone, navigate, see where you are |
| 👣 | **02 — First Tracks** | Make your first commit |
| 🌿 | **03 — Trail Splits** | Branches: how to work without breaking things |
| 🌄 | **04 — The Clearing** | Pull requests: where solo becomes team |
| 🛠️ | **05 — Three Tools In Practice** | Same task three ways |
| 🕳️ | **06 — Quicksand** | Merge conflicts |
| 🪢 | **07 — Vines & Ropes** | Recovery: "I broke it, now what" |
| 🐆 | **08 — The Tribe** | Code review etiquette for humans + AI |
| 👑 | **🎯 Final Boss** | Real repo, real bug, real PR |

---

## 🧭 Start Here

**[👉 Level 00 — The Three Tools](./00-the-three-tools.md)** — 5-minute read. The mental model.

Then **[Level 01 — Base Camp](./01-base-camp/README.md)** when you're ready to play.

---

## 🌿 Built by

[Rabbithole](https://github.com/Rabbithole-llc) — a community for builders who'd rather make the future than wait for it.

This course is fully free and open. Star the repo if it helped you. Send it to a friend who's stuck. That's how we grow.

🌴 *Welcome to the jungle.*
JUNGLE_README_EOF

# 2. Level 00
echo "📝 Creating 00-the-three-tools.md..."
cat > 00-the-three-tools.md << 'LEVEL_00_EOF'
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
LEVEL_00_EOF

# 3. Level 01 folder + README
echo "📝 Creating 01-base-camp/..."
mkdir -p 01-base-camp
cat > 01-base-camp/README.md << 'LEVEL_01_EOF'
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
LEVEL_01_EOF

# 4. check.sh
echo "📝 Creating 01-base-camp/check.sh..."
cat > 01-base-camp/check.sh << 'CHECK_SCRIPT_EOF'
#!/bin/bash
# 🏕️ Level 01 — Base Camp Check
# Run from the root of the git-jungle repo:
#   bash 01-base-camp/check.sh

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
BOLD='\033[1m'
NC='\033[0m'

PASS=0
FAIL=0

echo ""
echo -e "${BLUE}${BOLD}🏕️  Level 01 — Base Camp Check${NC}"
echo -e "${BLUE}=================================${NC}"
echo ""

# Check 1: Inside a Git repo?
echo -e "${BOLD}[1/5]${NC} Are you inside a Git repo?"
if git rev-parse --git-dir > /dev/null 2>&1; then
  echo -e "      ${GREEN}✅ Yes — Git is watching.${NC}"
  PASS=$((PASS+1))
else
  echo -e "      ${RED}❌ No — you don't seem to be in a Git repo.${NC}"
  echo -e "      ${YELLOW}Hint: did you 'cd ~/code/git-jungle' first?${NC}"
  FAIL=$((FAIL+1))
fi
echo ""

# Check 2: Right repo?
echo -e "${BOLD}[2/5]${NC} Are you in the git-jungle repo?"
REPO_ROOT=$(git rev-parse --show-toplevel 2>/dev/null)
if [[ "$REPO_ROOT" == *"git-jungle"* ]]; then
  echo -e "      ${GREEN}✅ Yes — $REPO_ROOT${NC}"
  PASS=$((PASS+1))
else
  echo -e "      ${RED}❌ Not in git-jungle.${NC}"
  FAIL=$((FAIL+1))
fi
echo ""

# Check 3: Clean tree?
echo -e "${BOLD}[3/5]${NC} Working tree clean?"
if [[ -z $(git status --porcelain 2>/dev/null) ]]; then
  echo -e "      ${GREEN}✅ Yes — nothing changed since last commit.${NC}"
  PASS=$((PASS+1))
else
  echo -e "      ${YELLOW}⚠️  Uncommitted changes — fine for learning.${NC}"
  PASS=$((PASS+1))
fi
echo ""

# Check 4: On main?
echo -e "${BOLD}[4/5]${NC} On the main branch?"
CURRENT_BRANCH=$(git branch --show-current 2>/dev/null)
if [[ "$CURRENT_BRANCH" == "main" ]]; then
  echo -e "      ${GREEN}✅ Yes — on 'main'.${NC}"
  PASS=$((PASS+1))
else
  echo -e "      ${YELLOW}⚠️  On '$CURRENT_BRANCH' — try: git switch main${NC}"
  FAIL=$((FAIL+1))
fi
echo ""

# Check 5: Synced with remote?
echo -e "${BOLD}[5/5]${NC} Synced with GitHub?"
git fetch origin --quiet 2>/dev/null
LOCAL=$(git rev-parse @ 2>/dev/null)
REMOTE=$(git rev-parse @{u} 2>/dev/null)
if [[ "$LOCAL" == "$REMOTE" ]]; then
  echo -e "      ${GREEN}✅ In sync.${NC}"
  PASS=$((PASS+1))
elif [[ -z "$REMOTE" ]]; then
  echo -e "      ${YELLOW}⚠️  No remote configured (offline?). Okay for now.${NC}"
  PASS=$((PASS+1))
else
  echo -e "      ${YELLOW}⚠️  Out of sync. Try: git pull${NC}"
  FAIL=$((FAIL+1))
fi
echo ""

# Verdict
echo -e "${BLUE}=================================${NC}"
TOTAL=$((PASS+FAIL))
if [[ $FAIL -eq 0 ]]; then
  echo -e "${GREEN}${BOLD}🌿 LEVEL 01 COMPLETE — $PASS/$TOTAL${NC}"
  echo ""
  echo -e "${GREEN}You made it to Base Camp.${NC}"
  echo -e "${GREEN}The trail continues...${NC}"
  echo ""

  # Plant a save tag
  if ! git tag | grep -q "level-01-complete"; then
    git tag level-01-complete 2>/dev/null && \
      echo -e "${GREEN}🏷️  Save point planted: 'level-01-complete'${NC}"
    echo -e "   View save points: ${BLUE}git tag --list${NC}"
    echo ""
  fi
  exit 0
else
  echo -e "${RED}${BOLD}🌧  Not yet — $PASS/$TOTAL passed.${NC}"
  echo ""
  echo -e "${YELLOW}Re-read the level, fix what's failing, run again.${NC}"
  echo ""
  exit 1
fi
CHECK_SCRIPT_EOF

chmod +x 01-base-camp/check.sh

# 5. Coming-soon placeholder
echo "📝 Creating _coming-soon.md..."
cat > _coming-soon.md << 'COMING_SOON_EOF'
# 🚧 Coming Soon

This level is still being built.

**Playable today:**
- ✅ [Level 00 — The Three Tools](./00-the-three-tools.md)
- ✅ [Level 01 — Base Camp](./01-base-camp/README.md)

**Want to know when this drops?** Star the repo on GitHub.

🌿
COMING_SOON_EOF

# 6. Stub folders for later levels
echo "📝 Stubbing remaining level folders..."
for level in 02-first-tracks 03-trail-splits 04-the-clearing 05-three-tools-in-practice 06-quicksand 07-vines-and-ropes 08-the-tribe; do
  mkdir -p "$level"
  cp _coming-soon.md "$level/README.md"
done

# 7. Final files
touch FINAL-BOSS.md
echo "# 🎯 Final Boss" > FINAL-BOSS.md
echo "" >> FINAL-BOSS.md
echo "Coming soon. The graduation challenge — a real bug in a real repo." >> FINAL-BOSS.md

touch JUNGLE-GUIDES.md
echo "# 🐆 Jungle Guides" > JUNGLE-GUIDES.md
echo "" >> JUNGLE-GUIDES.md
echo "Hall of fame for those who beat the Final Boss." >> JUNGLE-GUIDES.md
echo "" >> JUNGLE-GUIDES.md
echo "*Pending first guide. Will yours be the name on this list?*" >> JUNGLE-GUIDES.md

echo ""
echo "✅ Bootstrap complete!"
echo ""
echo "Next steps:"
echo "  1. git status            (review what was created)"
echo "  2. git add ."
echo "  3. git commit -m 'feat: ship base course content'"
echo "  4. git push -u origin feat/base-course-content"
echo "  5. Open the PR on GitHub, squash-merge"
echo "  6. git switch main && git pull"
echo ""
echo "🌴 Now you can hand off to Cowork for the playground build."
