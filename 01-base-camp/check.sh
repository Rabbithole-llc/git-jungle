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
