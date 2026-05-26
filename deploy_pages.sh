#!/bin/bash

# Configuration
DIR="/Volumes/wwk_nvme/Users/wwkoon/.openclaw/workspace/claude_test"
REPO_URL="https://github.com/fimtestxyz/claude-code-guide"

# Colors for polish Output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}⚡ Claude Code Masterclass Publisher & Git Sync v1.0${NC}"
echo -e "--------------------------------------------------------"

# 1. Verify we are in the correct repository
if [ ! -d "$DIR/.git" ]; then
    echo -e "${RED}❌ Error: Local Git repository not found in $DIR.${NC}"
    exit 1
fi

# 2. Check for unstaged changes or new files
CHANGES=$(git -C "$DIR" status --porcelain)

if [ -z "$CHANGES" ]; then
    echo -e "${GREEN}✨ Workspace is completely clean. No new changes detected since last sync.${NC}"
    echo -e "💡 Try adding a new Markdown article under 'chapters/' to commit and publish!"
    exit 0
fi

echo -e "${YELLOW}📝 Detected modifications/additions in workspace:${NC}"
echo "$CHANGES"
echo "--------------------------------------------------------"

# 3. Stage changes
echo -e "${BLUE} Staging all changes...${NC}"
git -C "$DIR" add .
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Error: Failed to stage changes.${NC}"
    exit 1
fi

# 4. Prompt for custom commit message or default
echo -e "${YELLOW}💬 Enter commit message [Press Enter to auto-generate]:${NC}"
read -r USER_MSG

if [ -z "$USER_MSG" ]; then
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    USER_MSG="update: publish new content revisions & article additions ($TIMESTAMP)"
fi

# 5. Commit changes
echo -e "${BLUE}💾 Creating local commit: \"$USER_MSG\"...${NC}"
git -C "$DIR" commit -m "$USER_MSG"
if [ $? -ne 0 ]; then
    echo -e "${RED}❌ Error: Commit failed.${NC}"
    exit 1
fi

# 6. Push upstream to GitHub
echo -e "${BLUE}🚀 Pushing changes upstream to GitHub (branch: main)...${NC}"
git -C "$DIR" push origin main

if [ $? -eq 0 ]; then
    echo -e "--------------------------------------------------------"
    echo -e "${GREEN}🎉 PUSHED SUCCESSFULLY TO GITHUB!${NC}"
    echo -e "${BLUE}🔗 Repository URL: ${NC}${REPO_URL}"
    echo -e "--------------------------------------------------------"
    echo -e "${YELLOW}☁️  Cloudflare Pages Deployment:${NC}"
    echo -e "   Cloudflare Pages connects natively directly to GitHub."
    echo -e "   Once configured, each commit pushed to '${BLUE}main${NC}' automatically triggers"
    echo -e "   a Cloudflare Pages rebuild. The latest contents are live globally in seconds!"
    echo -e ""
    echo -e "👉 ${BLUE}First-Time Setup for Cloudflare Pages:${NC}"
    echo -e "   1. Go to your Cloudflare Dashboard: ${BLUE}https://dash.cloudflare.com/${NC}"
    echo -e "   2. Click on ${BLUE}Workers & Pages${NC} -> ${BLUE}Create application${NC} -> ${BLUE}Pages${NC}."
    echo -e "   3. Click ${BLUE}Connect to Git${NC} and authorize your GitHub account."
    echo -e "   4. Select your repository: ${YELLOW}fimtestxyz/claude-code-guide${NC}."
    echo -e "   5. Click ${BLUE}Begin setup${NC}."
    echo -e "   6. Under Build settings:"
    echo -e "      - Framework preset: ${YELLOW}None${NC} (this is a static HTML/JS app!)"
    echo -e "      - Build command: ${YELLOW}[Leave Empty]${NC}"
    echo -e "      - Build output directory: ${YELLOW}[Leave Empty / defaults to root]${NC}"
    echo -e "   7. Click ${BLUE}Save and Deploy${NC}."
    echo -e "--------------------------------------------------------"
    echo -e "${GREEN}🔥 Done! From now on, simply run this script to publish any content additions!${NC}"
else
    echo -e "${RED}❌ Error: Failed to push to GitHub remote.${NC}"
    exit 1
fi
