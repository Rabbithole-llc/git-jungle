#!/bin/bash
# bootstrap-lesson-2.sh
#
# Updates all stub READMEs (Levels 02-08) with active-development framing.
# Run this from inside ~/code/git-jungle to generate the file changes,
# then practice the Git workflow (status, diff, add, commit, push, PR, merge, pull).
#
# USAGE (the workflow practice — the part that actually teaches you):
#   1. cd ~/code/git-jungle
#   2. git switch main
#   3. git pull                          # SYNC RITUAL — start every time
#   4. git switch -c feat/level-stubs    # branch
#   5. bash bootstrap-lesson-2.sh        # generate the changes
#   6. git status                        # see what changed
#   7. git diff                          # READ what changed (q to exit pager)
#   8. git add .                         # stage everything
#   9. git commit -m "feat: improve level stubs with active-dev framing"
#  10. git push -u origin feat/level-stubs
#  11. Open PR on GitHub, squash-merge, delete branch
#  12. git switch main && git pull       # SYNC RITUAL — close the loop
#  13. git branch -d feat/level-stubs    # delete local branch
#  14. git log --oneline                 # see your work in history (q to exit)

set -e

echo "🌴 Lesson 2: updating Level 02-08 stub READMEs..."
echo ""

if [[ ! -d ".git" ]]; then
  echo "❌ Error: not in a Git repo. cd ~/code/git-jungle first."
  exit 1
fi

# Level 02
cat > 02-first-tracks/README.md << 'EOF'
# 👣 Level 02 — First Tracks

> *You made it to Base Camp. Now we leave footprints.*

**Status:** 🛠️ Active development.

---

## What you'll learn here (preview)

- How to make changes to files in a real repo
- How to **stage** changes with `git add`
- How to save them as **commits** with `git commit -m`
- How to **push** them to GitHub with `git push`
- How to read your commit history with `git log --oneline`

This is where you stop being a *visitor* in the repo and start being a *contributor*.

---

## 🌐 The full immersive version

The interactive web playground is being built at **git-jungle.vercel.app** — a neon-jungle simulator where you'll watch branches grow as you type commands.

⏳ Until it ships:
- Re-run `bash 01-base-camp/check.sh` to confirm Level 01 is still solid
- Star the repo on GitHub to get notified when Level 02 drops

🌿
EOF

# Level 03
cat > 03-trail-splits/README.md << 'EOF'
# 🌿 Level 03 — Trail Splits

> *The trail forks. You learn to take both paths without getting lost.*

**Status:** 🛠️ Active development.

---

## What you'll learn here (preview)

- What a **branch** actually is (a movable label, not a copy of your files)
- How to create branches with `git switch -c`
- How to switch between branches without losing work
- Why branches are how teams parallelize work safely
- The difference between **GitHub Flow** (main + features) and **Git Flow** (main + dev + features)

---

## 🌐 Full immersive version

Coming at **git-jungle.vercel.app** — watch branches sprout in real-time as you type.

🌿
EOF

# Level 04
cat > 04-the-clearing/README.md << 'EOF'
# 🌄 Level 04 — The Clearing

> *Where solo work becomes team work.*

**Status:** 🛠️ Active development.

---

## What you'll learn here (preview)

- What a **Pull Request (PR)** actually is and why it exists
- How to write a PR description that respects reviewers' time
- The difference between **squash merge**, **merge commit**, and **rebase**
- How to self-review your own diff on GitHub.com before merging
- Why **branch protection** exists and how to set it up

This is the level where you graduate from "I can use Git" to "I can collaborate on real software."

---

## 🌐 Full immersive version

Coming at **git-jungle.vercel.app**.

🌿
EOF

# Level 05
cat > 05-three-tools-in-practice/README.md << 'EOF'
# 🛠️ Level 05 — Three Tools In Practice

> *The terminal taught you the language. Now learn when to put it down.*

**Status:** 🛠️ Active development.

---

## What you'll learn here (preview)

- The same task, three different ways: **terminal**, **GitHub Desktop**, **GitHub.com**
- How to do **visual diff review** in GitHub Desktop or VS Code
- How to **stage hunks** (commit only some lines from a file)
- The "Claude Code exception": when AI is editing your code, stay in terminal
- The pro pattern: terminal → desktop → GitHub.com, fluidly

This is the level that turns you into someone who picks the right tool for the job — instead of forcing every problem through one workflow.

---

## 🌐 Full immersive version

Coming at **git-jungle.vercel.app**.

🌿
EOF

# Level 06
cat > 06-quicksand/README.md << 'EOF'
# 🕳️ Level 06 — Quicksand

> *Every adventurer falls into one. The good ones know how to climb out.*

**Status:** 🛠️ Active development.

---

## What you'll learn here (preview)

- What a **merge conflict** actually is, and why it happens
- How to read conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`) without panicking
- How to resolve conflicts in the terminal vs in VS Code
- A pre-staged conflict scenario you'll resolve hands-on
- The mindset shift: conflicts aren't errors, they're a question Git asks you

The boss every Git learner faces. After this level, conflicts go from terrifying to routine.

---

## 🌐 Full immersive version

Coming at **git-jungle.vercel.app**.

🌿
EOF

# Level 07
cat > 07-vines-and-ropes/README.md << 'EOF'
# 🪢 Level 07 — Vines & Ropes

> *"I broke it. Now what?" — every developer, every week.*

**Status:** 🛠️ Active development.

---

## What you'll learn here (preview)

- `git stash` — tucking away work-in-progress without committing
- `git reflog` — Git's secret undo history (you almost never lose work)
- `git revert` vs `git reset` — when each is safe (and when each is dangerous)
- The "I'm lost, what do I do" decision tree
- Three pre-staged disasters you'll recover from

The recovery toolkit you didn't know you needed until you needed it.

---

## 🌐 Full immersive version

Coming at **git-jungle.vercel.app**.

🌿
EOF

# Level 08
cat > 08-the-tribe/README.md << 'EOF'
# 🐆 Level 08 — The Tribe

> *Code review is a love language. Learn to speak it.*

**Status:** 🛠️ Active development.

---

## What you'll learn here (preview)

- How to write a PR description that respects reviewers' time
- How to give review feedback (comment on code, not people)
- How to receive feedback without ego
- Working with AI agents that open PRs on your behalf
- The unspoken rules of code review etiquette

The soft skills that separate good engineers from great ones.

---

## 🌐 Full immersive version

Coming at **git-jungle.vercel.app**.

🌿
EOF

echo "✅ Updated 7 stub READMEs:"
echo "   02-first-tracks/README.md"
echo "   03-trail-splits/README.md"
echo "   04-the-clearing/README.md"
echo "   05-three-tools-in-practice/README.md"
echo "   06-quicksand/README.md"
echo "   07-vines-and-ropes/README.md"
echo "   08-the-tribe/README.md"
echo ""
echo "🌿 Now practice the Git workflow:"
echo "   1. git status            # see what changed"
echo "   2. git diff              # READ what changed (press q to exit)"
echo "   3. git add ."
echo "   4. git commit -m 'feat: improve level stubs with active-dev framing'"
echo "   5. git push -u origin feat/level-stubs"
echo "   6. Open PR on GitHub, squash-merge, delete branch"
echo "   7. git switch main && git pull   # the closing sync ritual"
echo "   8. git branch -d feat/level-stubs"
echo "   9. git log --oneline             # see your work in history (q to exit)"
echo ""
echo "🌴 The bootstrap typed for you. Now YOU practice the workflow."
