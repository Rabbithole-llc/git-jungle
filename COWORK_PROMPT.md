# 🤖 Cowork Handoff Prompt

**Copy and paste the following into Cowork (or Dispatch, or Claude Code) to begin the build.**

You can edit the Milestone target at the top depending on whether you want the agent to do all 3 milestones or stop after Milestone 1 for review first.

---

## Recommended approach: do Milestone 1 first, review, then continue

Cowork agents are most reliable when given one milestone at a time with a clear stop condition. Below is the prompt for **Milestone 1 only**. After you review the deployed build, run a fresh prompt for Milestone 2.

---

## PROMPT TO PASTE 👇👇👇

```
You are building Milestone 1 of "Git Jungle" — an interactive Git learning playground.

REPO: https://github.com/Rabbithole-llc/git-jungle
BRANCH TO CREATE: feat/web-playground-milestone-1
WORKING DIRECTORY: /playground (subdirectory inside the repo)

CONTEXT FILES:
- /SPEC.md — Full product specification. READ THIS FIRST.
- /DESIGN.md — Visual design tokens (colors, typography, spacing). USE THESE EXACT VALUES.

YOUR TASK:
Complete ONLY Milestone 1 as defined in SPEC.md Section 10. Do not start Milestone 2.

MILESTONE 1 ACCEPTANCE CRITERIA (from SPEC.md):
- [ ] Vite + React + Tailwind project scaffolded in /playground
- [ ] Vercel auto-deploy configured (vercel.json, root directory /playground)
- [ ] Intro animation plays correctly (SPEC §5.1) — 30 seconds, all stages
- [ ] After intro, main 3-panel layout renders (SPEC §5.2)
- [ ] These commands work: git status, git commit -m, git branch, git switch, git merge
- [ ] GitGraph component renders branches and commits as animated SVG
- [ ] Visual style matches DESIGN.md neon-jungle tokens exactly
- [ ] First 3 lessons (1.1, 1.2, 2.1) play through to completion
- [ ] All Section 8 animations implemented for supported commands

PROCESS RULES:
1. Read SPEC.md and DESIGN.md fully before writing code
2. Create the branch: feat/web-playground-milestone-1
3. Scaffold the Vite project in /playground
4. Build in this order: engine first, then components, then animations, then polish
5. Commit in small logical chunks with clear messages following conventional commits format (feat:, fix:, chore:, etc.)
6. Write tests in /playground/tests/gitEngine.test.js for the engine
7. After all checkboxes pass, tag the commit `milestone-1`
8. Open a PR titled "feat: Milestone 1 — Visual Skeleton + Core Commands"
9. PR description should list which acceptance criteria are met

DO NOT:
- Build any of Milestone 2 or 3 features
- Add user accounts, persistence beyond sessionStorage, or any backend
- Use a state library beyond React Context + useReducer
- Deviate from the locked tech stack (React + Vite + Tailwind + Framer Motion)
- Invent design tokens — use only what's in DESIGN.md

WHEN DONE:
Output a status report:
- Which acceptance criteria pass (✅) and fail (❌)
- The PR URL
- The Vercel preview URL
- Any open questions or decisions you made that weren't specified
- Estimated time spent

If you hit a blocker that requires JRP's input, stop and report it instead of guessing.
```

---

## Notes on running this with Cowork specifically

If using **Cowork**, before pasting the prompt:

1. Make sure Cowork has access to the `Rabbithole-llc/git-jungle` repo
2. Place SPEC.md and DESIGN.md at the repo root on the `main` branch first (push them via your normal flow)
3. Verify Cowork has Vercel access (or skip the Vercel deploy step and have JRP do it manually after the PR merges)

If using **Claude Code locally**, run from inside the repo directory and the prompt above works as-is.

If using **Dispatch**, the prompt is the same — Dispatch is designed to run multi-step engineering tasks like this.

---

## What you should expect

**Time:** A capable agent should complete Milestone 1 in 3-5 hours of compute time. Could be much faster if it's allowed to work without checkpoints.

**Output:** A working Vercel preview URL where the intro animation plays and you can run the 5 listed commands. NOT a finished product yet — it's the visual skeleton.

**Cost (rough estimate):** Depends on the agent. Cowork via Claude Sonnet 4.6 pricing is your call. Most engineering tasks of this size land in the $5-20 range.

---

## After Milestone 1

When the agent reports done:

1. Open the Vercel preview URL
2. Play through the intro
3. Try each of the 5 commands
4. Confirm the visual matches DESIGN.md (especially neon green tones, dark background, glow effects)
5. If it looks right → merge the PR → kick off Milestone 2 with a fresh prompt
6. If it doesn't → leave PR comments specifying what's off, ask the agent to revise

Repeat for Milestones 2 and 3.

---

## Final reminder

You wanted "truly gamified, immersive." This spec delivers that, but only if the agent executes faithfully. Review the Milestone 1 build with that lens — does it FEEL like a game, or does it feel like a tutorial? If it feels tutorial-y, push the agent to lean harder into the neon-jungle aesthetic and the animation feel before moving on.

🌴 Build well. The jungle is patient.
