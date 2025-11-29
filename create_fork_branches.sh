#!/bin/bash
# Script to create local branches for each fork

# Priority fork first
echo "Creating branch for jeremyb31/main (priority)..."
git checkout -b jeremyb31/main fork-jeremyb31/main 2>/dev/null || echo "  Branch jeremyb31/main already exists"

# Create branches for all other forks
# Format: <username>/<branch-name>

# Forks with 'main' branch
for owner in Wolfdv1 wxzmz hmdevelopers ArcherHood CharlesJin6 KloudKopy FancyMTH schwar3kat Kethen kairin kinchims themactep ocean9914 tyz80000 bingo125; do
    branch_name="${owner}/main"
    remote_name="fork-${owner}"
    echo "Creating branch: ${branch_name}"
    git checkout -b "${branch_name}" "${remote_name}/main" 2>/dev/null || echo "  Branch ${branch_name} already exists"
done

# Forks with 'master' branch
for owner in fb87 lc-may darcyg ngoleongwei ziyao233 jeff-cn rafaellupo jimsmt gmh5225 PixelPacket csrbzhb LiangqinGong anatoliiii; do
    branch_name="${owner}/master"
    remote_name="fork-${owner}"
    echo "Creating branch: ${branch_name}"
    git checkout -b "${branch_name}" "${remote_name}/master" 2>/dev/null || echo "  Branch ${branch_name} already exists"
done

# Special cases
echo "Creating branch: Thedemon007/tenda"
git checkout -b Thedemon007/tenda fork-Thedemon007/tenda 2>/dev/null || echo "  Branch Thedemon007/tenda already exists"

echo "Creating branch: Kethen/6.13"
git checkout -b Kethen/6.13 fork-Kethen/6.13 2>/dev/null || echo "  Branch Kethen/6.13 already exists"

echo "Creating branch: kinchims/test"
git checkout -b kinchims/test fork-kinchims/test 2>/dev/null || echo "  Branch kinchims/test already exists"

echo "Creating branch: jimsmt/20240929"
git checkout -b jimsmt/20240929 fork-jimsmt/20240929 2>/dev/null || echo "  Branch jimsmt/20240929 already exists"

echo "Creating branch: PixelPacket/codex/write-architecture-overview-of-repo"
git checkout -b PixelPacket/codex/write-architecture-overview-of-repo fork-PixelPacket/codex/write-architecture-overview-of-repo 2>/dev/null || echo "  Branch PixelPacket/codex/write-architecture-overview-of-repo already exists"

# Return to main branch
git checkout main

echo ""
echo "All fork branches created. Current branches:"
git branch | grep -E "(jeremyb31|Wolfdv1|wxzmz|fb87|lc-may|darcyg|ngoleongwei|Thedemon007|ziyao233|jeff-cn|hmdevelopers|ArcherHood|CharlesJin6|KloudKopy|FancyMTH|schwar3kat|Kethen|kairin|kinchims|rafaellupo|jimsmt|gmh5225|PixelPacket|csrbzhb|LiangqinGong|anatoliiii|themactep|ocean9914|tyz80000|bingo125)" | head -20

