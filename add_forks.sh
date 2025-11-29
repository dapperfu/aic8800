#!/bin/bash
# Script to add fork remotes and fetch branches

# List of forks to add (owner/repo format)
# Skipping dapperfu/aic8800 as it's the target repository
FORKS=(
    "jeremyb31/aic8800"
    "Wolfdv1/aic8800"
    "wxzmz/aic8800"
    "fb87/aic8800"
    "lc-may/aic8800"
    "darcyg/aic8800_ipc"
    "ngoleongwei/aic8800"
    "Thedemon007/aic8800"
    "ziyao233/aic8800-wifi"
    "jeff-cn/aic8800"
    "hmdevelopers/aic8800"
    "ArcherHood/aic8800"
    "CharlesJin6/aic8800"
    "KloudKopy/aic8800"
    "FancyMTH/aic8800_linux_drvier"
    "schwar3kat/aic8800"
    "Kethen/aic8800"
    "kairin/aic8800"
    "kinchims/aic8800"
    "rafaellupo/aic8800"
    "jimsmt/aic8800"
    "gmh5225/aic8800"
    "PixelPacket/aic8800"
    "csrbzhb/aic8800-wifi"
    "LiangqinGong/aic8800"
    "anatoliiii/aic8800-wifi"
    "themactep/aic8800"
    "ocean9914/aic8800"
    "tyz80000/aic8800_linux_drvier"
    "bingo125/aic8800"
)

for fork in "${FORKS[@]}"; do
    owner=$(echo "$fork" | cut -d'/' -f1)
    repo=$(echo "$fork" | cut -d'/' -f2)
    remote_name="fork-${owner}"
    
    echo "Adding remote: ${remote_name} -> ${fork}"
    git remote add "${remote_name}" "https://github.com/${fork}.git" 2>/dev/null || echo "  Remote ${remote_name} already exists, skipping..."
done

echo ""
echo "Fetching all fork remotes..."
git fetch --all

