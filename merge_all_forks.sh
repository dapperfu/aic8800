#!/bin/bash
# Script to merge all fork branches into merge/all-forks

# List of forks to merge (already merged jeremyb31/main)
FORKS_TO_MERGE=(
    "Wolfdv1/main"
    "wxzmz/main"
    "fb87/master"
    "lc-may/master"
    "darcyg/master"
    "ngoleongwei/master"
    "Thedemon007/tenda"
    "ziyao233/master"
    "jeff-cn/master"
    "hmdevelopers/main"
    "ArcherHood/main"
    "CharlesJin6/main"
    "KloudKopy/main"
    "FancyMTH/main"
    "schwar3kat/main"
    "Kethen/main"
    "kairin/main"
    "kinchims/main"
    "rafaellupo/master"
    "jimsmt/master"
    "gmh5225/master"
    "PixelPacket/master"
    "csrbzhb/master"
    "LiangqinGong/master"
    "anatoliiii/master"
    "themactep/main"
    "ocean9914/main"
    "tyz80000/main"
    "bingo125/main"
)

LOG_FILE="merge_log.txt"
echo "Fork Merge Log - $(date)" > "${LOG_FILE}"
echo "========================================" >> "${LOG_FILE}"

for fork_branch in "${FORKS_TO_MERGE[@]}"; do
    echo ""
    echo "Processing: ${fork_branch}"
    echo "Processing: ${fork_branch}" >> "${LOG_FILE}"
    
    # Check if branch exists
    if ! git show-ref --verify --quiet refs/heads/"${fork_branch}"; then
        echo "  ERROR: Branch ${fork_branch} does not exist, skipping..."
        echo "  ERROR: Branch ${fork_branch} does not exist, skipping..." >> "${LOG_FILE}"
        continue
    fi
    
    # Check if there are any commits to merge
    commits_ahead=$(git rev-list --count HEAD.."${fork_branch}" 2>/dev/null || echo "0")
    commits_behind=$(git rev-list --count "${fork_branch}"..HEAD 2>/dev/null || echo "0")
    
    echo "  Commits ahead: ${commits_ahead}, Commits behind: ${commits_behind}"
    echo "  Commits ahead: ${commits_ahead}, Commits behind: ${commits_behind}" >> "${LOG_FILE}"
    
    if [ "${commits_ahead}" -eq 0 ]; then
        echo "  SKIP: No new commits to merge"
        echo "  SKIP: No new commits to merge" >> "${LOG_FILE}"
        continue
    fi
    
    # Attempt merge with --allow-unrelated-histories for forks that may have diverged
    if git merge "${fork_branch}" --no-ff --allow-unrelated-histories -m "Merge ${fork_branch} into merge/all-forks" 2>&1 | tee -a "${LOG_FILE}"; then
        echo "  SUCCESS: Merged ${fork_branch}"
        echo "  SUCCESS: Merged ${fork_branch}" >> "${LOG_FILE}"
    else
        echo "  CONFLICT: Merge conflict in ${fork_branch}"
        echo "  CONFLICT: Merge conflict in ${fork_branch}" >> "${LOG_FILE}"
        # Check if merge is in progress
        if [ -f .git/MERGE_HEAD ]; then
            echo "  Resolving conflicts automatically where possible..."
            # Try to resolve simple conflicts automatically
            git checkout --ours . 2>/dev/null || true
            git add -A 2>/dev/null || true
            if git commit -m "Merge ${fork_branch} into merge/all-forks (conflicts resolved)" 2>&1 | tee -a "${LOG_FILE}"; then
                echo "  SUCCESS: Conflicts resolved and committed"
                echo "  SUCCESS: Conflicts resolved and committed" >> "${LOG_FILE}"
            else
                git merge --abort 2>/dev/null || true
                echo "  ABORTED: Merge aborted, will need manual resolution"
                echo "  ABORTED: Merge aborted, will need manual resolution" >> "${LOG_FILE}"
            fi
        else
            echo "  ABORTED: Merge aborted"
            echo "  ABORTED: Merge aborted" >> "${LOG_FILE}"
        fi
    fi
done

echo ""
echo "Merge process complete. Check ${LOG_FILE} for details."

