# SPEC.md — Git Jungle Web Playground

> **What this document is:** the complete build specification for an interactive Git learning playground. An autonomous coding agent (Cowork, Dispatch, Claude Code) should be able to read this and build the product without needing further clarification.

---

## 1. Product Summary

**Name:** Git Jungle (web playground)
**URL target:** `https://git-jungle.vercel.app`
**Audience:** Builders and founders who use AI tools (Claude Code, Cursor, etc.) and need Git fundamentals to ship.
**Core promise:** Learn Git by playing through a visual, interactive jungle expedition. Type real Git commands, watch branches and commits animate, complete lessons, then graduate to a real GitHub repo for the final boss.

**Single sentence:** *A neon-jungle-themed, browser-based Git simulator with 10+ commands and a guided lesson progression, deployed to Vercel as a single-page React app.*

---

## 2. Tech Stack (Locked)

| Layer | Choice |
|---|---|
| Framework | React 18 + Vite |
| Styling | Tailwind CSS |
| Animation | Framer Motion |
| Canvas/SVG | Native SVG (no canvas library needed) |
| State | React Context + useReducer (no external state lib needed for MVP) |
| Hosting | Vercel (auto-deploy from `main` branch of `Rabbithole-llc/git-jungle`) |
| Repo location | `/playground` subdirectory inside the existing `git-jungle` repo |

**Build command:** `npm run build`
**Output dir:** `dist/`
**Node version:** 20.x

**Why this stack:** Modern minimal React. Vite is fast, Tailwind matches the rest of JRP's projects, Framer Motion handles the animation requirements without custom animation code, Vercel auto-detects Vite and deploys with zero config.

---

## 3. File Structure

```
/playground/
├── package.json
├── vite.config.js
├── tailwind.config.js
├── postcss.config.js
├── index.html
├── vercel.json
├── README.md
├── public/
│   └── favicon.svg            # neon-jungle leaf icon
├── src/
│   ├── main.jsx               # React entry point
│   ├── App.jsx                # Root, routing between intro/game
│   ├── index.css              # Tailwind base + custom CSS variables
│   ├── components/
│   │   ├── Intro.jsx          # Auto-play intro animation
│   │   ├── Terminal.jsx       # Fake terminal where user types
│   │   ├── GitGraph.jsx       # SVG visualization of branches/commits
│   │   ├── LessonPanel.jsx    # Current lesson instructions sidebar
│   │   ├── ProgressMap.jsx    # 4-level progress indicator
│   │   ├── FinalBoss.jsx      # Transition screen to GitHub repo
│   │   └── ui/
│   │       ├── NeonButton.jsx
│   │       ├── GlowText.jsx
│   │       └── JungleBackground.jsx
│   ├── engine/
│   │   ├── gitEngine.js       # The Git simulator core (state machine)
│   │   ├── commands.js        # Command parser and handlers
│   │   ├── lessons.js         # Lesson definitions (data, not components)
│   │   └── achievements.js    # Win conditions, easter eggs
│   ├── data/
│   │   ├── introScript.js     # Intro animation script (timed)
│   │   └── glossary.js        # Term definitions for hover tooltips
│   └── hooks/
│       ├── useGitState.js     # Custom hook wrapping the engine
│       └── useTypewriter.js   # For voiceover-style intro text
└── tests/
    └── gitEngine.test.js      # Unit tests for the simulator logic
```

---

## 4. Visual Design

**See [DESIGN.md](./DESIGN.md) for full design tokens.** Summary:

- **Theme:** Stylized neon-jungle. Dark backgrounds, glowing greens, minimalist UI. Think *Tron* meets *Princess Mononoke*.
- **Primary palette:**
  - Background: `#0A0F0A` (near-black with a green tint)
  - Neon green primary: `#39FF14`
  - Soft green glow: `#7FFF7F`
  - Accent magenta: `#FF1493` (for commits/special events)
  - Muted dark green: `#1F3A1F` (panel backgrounds)
  - Off-white text: `#E8FFE8`
- **Typography:**
  - Headings: `JetBrains Mono` (Google Fonts)
  - Body: `Inter` (Google Fonts)
  - Terminal: `JetBrains Mono` exclusively
- **Animation feel:** smooth, organic, with subtle glows and particle-like effects on branch creation. Never harsh. Default animation duration: 600ms with `easeOut`.
- **Vibe references for the agent:** glowing leaves on dark canvas, faint vine-line decorative elements at screen edges, occasional firefly particles drifting upward.

---

## 5. Core User Flow (Locked)

### 5.1 Landing — Auto-play Intro (~30 seconds)

User lands on the page. They DO NOT click anything. The experience starts automatically:

1. **0-3s:** Black screen. Title fades in: `🌴 GIT JUNGLE` in neon green. Subtitle below in muted green: *"Git for AI-era builders."*
2. **3-8s:** A single glowing dot appears center-left. Voiceover-style text types out below: *"Every project starts with a single commit."* The dot pulses softly.
3. **8-13s:** A horizontal line extends from the dot toward the right. A second dot appears at the end. Text changes: *"Every commit moves you forward."*
4. **13-19s:** A new line branches diagonally upward from the second dot. Text: *"Branches let you explore without breaking what works."*
5. **19-25s:** The branch line curves back and merges into the main line. Text: *"And merging is how you bring it all home."*
6. **25-28s:** The whole graph glows brighter. Text: *"This is Git. We'll teach you to wield it."*
7. **28-30s:** A neon button materializes below: **▸ ENTER THE JUNGLE**. Soft pulse animation.

**On button click:** transition to the main game view (Section 5.2). Intro can be skipped via `?skip=1` URL param for development.

### 5.2 Main Game Layout

Three-panel layout (responsive — collapses to stacked on mobile but desktop-first since you need keyboard for terminal):

```
┌────────────────────────────────────────────────────────────────┐
│  LessonPanel (left, 30%)  │  GitGraph (top-right, 70% width)  │
│  ─────────────────────    │  ───────────────────────────────  │
│  Level 1: Base Camp       │  [Visual SVG of branches/commits] │
│                           │                                    │
│  ▸ Run: git status        │                                    │
│                           │                                    │
│  Hints, glossary,         ├───────────────────────────────────┤
│  progress map             │  Terminal (bottom-right, 70% w)   │
│                           │  $ git status_                     │
│                           │  On branch main                    │
│                           │  Working tree clean                │
└────────────────────────────────────────────────────────────────┘
```

User reads the lesson on the left, types commands in the bottom terminal, sees the graph update in real-time on top right.

### 5.3 Lesson Progression

10 lessons across 4 levels, each ending with a win condition (specific Git state achieved):

**Level 1 — Base Camp**
- Lesson 1.1: First commit (`git status`, `git add`, `git commit`)
- Lesson 1.2: See your history (`git log`)

**Level 2 — First Tracks**
- Lesson 2.1: Make multiple commits (`git add`, `git commit` repeated)
- Lesson 2.2: Push to remote (`git push`)

**Level 3 — Trail Splits**
- Lesson 3.1: Create a branch (`git branch`, `git switch`)
- Lesson 3.2: Commit on a branch (`git commit` on feature)
- Lesson 3.3: Merge it back (`git merge`)

**Level 4 — The Clearing**
- Lesson 4.1: Pull from remote (`git pull`)
- Lesson 4.2: Resolve a planted conflict (concept-level intro)
- Lesson 4.3: Final challenge — a multi-step quest combining branch + commit + merge

Each lesson:
- Has a clear instruction in the LessonPanel
- Has a win condition (a specific Git state predicate)
- Auto-advances when the win condition is met
- Plays a subtle "level up" animation between lessons
- Awards a "save tag" (visual badge in the progress map)

### 5.4 Final Boss Transition

After Lesson 4.3 completes, a new fullscreen view takes over:

> **🎯 You've conquered the simulator.**
>
> *But the real jungle is on GitHub.*
>
> Now it's time for the Final Boss. A real repository. A real bug.
> Clone it, fix it, open a Pull Request. Get your name in JUNGLE-GUIDES.md.
>
> [▸ ACCEPT THE BOSS FIGHT]

The button links to `https://github.com/Rabbithole-llc/git-jungle#final-boss` (anchor to the boss instructions in the existing repo README).

---

## 6. Git Commands the Simulator Must Support

These are the **10+ commands** the simulator must handle. Group A is required for MVP. Group B is stretch.

### Group A — Required (MVP)
1. `git status` — Show current branch, staged/unstaged files, sync state
2. `git add <file>` and `git add .` — Stage files
3. `git commit -m "<msg>"` — Create a commit on current branch
4. `git log` and `git log --oneline` — Show commit history
5. `git branch <name>` — Create a branch (no switch)
6. `git switch <name>` — Switch to a branch
7. `git switch -c <name>` — Create + switch
8. `git merge <branch>` — Merge specified branch into current
9. `git push` — Push current branch to "remote" (visual indicator only)
10. `git pull` — Pull from "remote" (creates a fake new commit on remote then syncs)

### Group B — Nice to have
11. `git checkout <branch>` — Aliased to `git switch` for legacy support, with a tooltip note
12. `git restore <file>` — Unstage or revert a file
13. `git diff` — Show what's changed
14. `git stash` — Tuck away changes

**Error handling:** any unrecognized command shows an in-terminal error in red:
```
fatal: 'foo' is not a git command. See 'git --help'.
```

**Argument validation:** missing `-m` on commit shows: `Aborting commit due to empty commit message.` (matches real Git behavior — teaches the right reflex.)

---

## 7. The Git Engine (Core Logic)

The engine is a state machine that tracks the simulated repository. Defined in `src/engine/gitEngine.js`.

```javascript
// Conceptual state shape (the agent should refine in implementation)
const initialState = {
  branches: {
    main: { commits: ['c0'], head: 'c0' }
  },
  commits: {
    c0: { message: 'Initial commit', parents: [], author: 'You', branch: 'main' }
  },
  currentBranch: 'main',
  workingTree: {
    untracked: [],
    modified: [],
    staged: []
  },
  remote: {
    branches: { main: { commits: ['c0'], head: 'c0' } }
  },
  // For the visualizer
  graphLayout: { /* x,y positions for each commit node */ }
};
```

**Engine API:**

```javascript
// All commands return a result with stdout + state mutations
runCommand(command: string, state: GitState): {
  stdout: string,    // What to print in the terminal
  newState: GitState, // The updated state
  events: Event[]    // Animation triggers (e.g., "commit-created", "branch-merged")
}
```

**Key engine rules:**
- Every state change produces an event for the animator
- The graph layout auto-recomputes positions for SVG rendering
- Commit hashes are random 7-character strings (not real SHAs)
- The "remote" is just a parallel state object — `git push` copies branches over, `git pull` copies them back
- Conflicts are detected when merging two branches that both modified the same "file" (we abstract files as a simple list per commit)

---

## 8. Visual Animations (The "Wow" Layer)

Powered by Framer Motion. Each Git event triggers a specific animation:

| Event | Animation |
|---|---|
| `commit-created` | New circle appears at the right of current branch line. Pulses green twice. Branch line extends to it. (~600ms) |
| `branch-created` | New line sprouts diagonally from current commit, terminating in an empty circle. Branch label fades in. (~800ms) |
| `branch-switched` | The HEAD indicator (a small arrow icon) glides from old branch to new. (~400ms) |
| `merge-complete` | Two branch lines bend toward each other and fuse into a single commit. Particle burst on merge. (~1000ms) |
| `push` | Faint glow travels from local commit to remote section. (~700ms) |
| `pull` | Faint glow travels from remote to local. (~700ms) |
| `lesson-complete` | Whole panel pulses green. "Save tag" badge slides in from right. (~1200ms) |

All animations should be SKIPPABLE via a "Reduce motion" toggle in the corner (accessibility + speedrun mode).

---

## 9. Lesson Definition Format

Lessons live in `src/engine/lessons.js`. Data-driven so they're easy to edit:

```javascript
export const lessons = [
  {
    id: '1.1',
    level: 1,
    title: 'First Commit',
    instructions: `
      Welcome to Base Camp.

      Right now you're on the **main** branch with one initial commit.
      Let's add another.

      1. Run \`git status\` to see what's around you.
      2. Run \`git add jungle-supplies.txt\` to stage a file.
      3. Run \`git commit -m "pack supplies"\` to commit it.
    `,
    setup: (state) => {
      // Pre-populate the working tree with a file to stage
      state.workingTree.untracked.push('jungle-supplies.txt');
      return state;
    },
    winCondition: (state) => {
      const commits = Object.values(state.commits);
      return commits.length >= 2 && commits[1].message === 'pack supplies';
    },
    successMessage: '🌿 First commit committed. The trail begins.'
  },
  // ...more lessons
];
```

---

## 10. Build Milestones (DO IN ORDER)

The agent should NOT try to build everything at once. Each milestone results in a deployable Vercel build.

### Milestone 1 — Visual Skeleton (~3-4 hours)

**Acceptance criteria:**
- [ ] Vite + React + Tailwind project scaffolded in `/playground`
- [ ] Vercel auto-deploys from `main` to `git-jungle.vercel.app`
- [ ] Intro animation plays correctly (Section 5.1) — 30 seconds, all stages
- [ ] After intro, main 3-panel layout renders (Section 5.2)
- [ ] **Only these commands work:** `git status`, `git commit -m`, `git branch`, `git switch`, `git merge`
- [ ] GitGraph component renders branches and commits as animated SVG
- [ ] Visual style fully matches DESIGN.md neon-jungle tokens
- [ ] First 3 lessons (1.1, 1.2, 2.1) play through to completion
- [ ] All animations from Section 8 implemented for the supported commands

**Stop here. Deploy. Tag commit `milestone-1`. Wait for JRP review before proceeding.**

### Milestone 2 — Full Lesson Suite (~3-4 hours)

**Acceptance criteria:**
- [ ] All 10+ commands from Section 6 Group A work correctly
- [ ] All 10 lessons from Section 5.3 play through with correct win conditions
- [ ] LessonPanel auto-advances on win condition
- [ ] ProgressMap shows completed lessons with save-tag badges
- [ ] Terminal supports command history (up/down arrows)
- [ ] Terminal supports `clear` command
- [ ] Engine handles edge cases: switching branches with uncommitted changes, merging already-merged branches, etc.
- [ ] Unit tests in `tests/gitEngine.test.js` cover all 10 commands

**Tag commit `milestone-2`. Deploy. Wait for review.**

### Milestone 3 — Final Boss + Polish (~2-3 hours)

**Acceptance criteria:**
- [ ] Final boss transition screen (Section 5.4) appears after Lesson 4.3
- [ ] CTA button links to `https://github.com/Rabbithole-llc/git-jungle#final-boss`
- [ ] Easter egg: typing `git jungle` in the terminal reveals a hidden message
- [ ] Easter egg: konami code (↑↑↓↓←→←→BA) unlocks "speedrun mode" — animations 3x faster
- [ ] Glossary tooltips work on hover over any Git term
- [ ] Reduce-motion toggle in corner respects user preference
- [ ] Mobile responsive (stacked layout, terminal full-width on small screens)
- [ ] Lighthouse score >90 on Performance, Accessibility, Best Practices
- [ ] Open Graph + Twitter cards configured for the URL (with neon-jungle preview image)

**Tag commit `milestone-3`. Deploy. Ship.**

---

## 11. Out of Scope for MVP

Do NOT build these in the first 3 milestones:

- User accounts or authentication
- Saving progress across sessions (use sessionStorage at most, not localStorage)
- Multiplayer or shared state
- Sound effects or background music (Milestone 4 maybe)
- Real Git integration (no actual GitHub API calls — all simulation)
- More than the 4 levels described
- Voice acting (the "voiceover-style text" is just typewriter-animated text, no audio)
- Mobile-first design (desktop is primary, mobile gracefully degrades)

---

## 12. Acceptance Test Plan

For each milestone, JRP (or a reviewer) verifies:

1. **Cold load** the deployed URL in incognito → intro plays correctly
2. **Click skip** → main game appears
3. **Run every command in Section 6 Group A** → each produces correct visual + terminal output
4. **Complete every lesson** → win conditions trigger, ProgressMap updates
5. **Mobile test** → site is usable on iPhone Safari
6. **Lighthouse audit** → scores >90 in production
7. **Read the README in /playground** → instructions to run locally are clear

If any of these fail, the milestone isn't done.

---

## 13. Repository Setup

The playground lives in `/playground` inside the existing `Rabbithole-llc/git-jungle` repo. The agent should:

1. Create a new branch: `feat/web-playground-milestone-1`
2. Inside the repo, create `/playground/` and scaffold the Vite project there
3. Add a `vercel.json` at the repo root (or in /playground) that tells Vercel to build from `/playground`
4. Update the root README.md to add a "🎮 Try the playground" button at the top linking to `git-jungle.vercel.app`
5. Commit progress in small, logical chunks (good commit messages per Git Jungle's own pedagogy)
6. Push the branch, open a PR, link milestone tag in PR description

The Vercel project setup (one-time, JRP does this manually):
- Connect Vercel to `Rabbithole-llc/git-jungle`
- Set Root Directory to `/playground`
- Framework preset: Vite
- Build command: `npm run build`
- Output directory: `dist`
- Set production branch to `main` for `git-jungle.vercel.app` domain

---

## 14. Definition of "Done"

The product is shippable to AJ when ALL of the following are true:

- [ ] Live at `https://git-jungle.vercel.app`
- [ ] All 3 milestones' acceptance criteria pass
- [ ] JRP has personally played through all 10 lessons end-to-end without bugs
- [ ] Final Boss CTA correctly routes to the GitHub repo
- [ ] At least one easter egg is functional
- [ ] Mobile load tested on a real iPhone
- [ ] OG image preview shows correctly when URL pasted in iMessage/Slack

When all checked, JRP sends AJ the link with a one-line message: *"Built you something. ~30 minutes. Tell me everything that confused you."*

---

*🌴 Welcome to the jungle.*
