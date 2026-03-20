#!/bin/bash
# CB-Spider Wiki Update Script

echo "==================================="
echo "CB-Spider Wiki Update Script"
echo "==================================="
echo ""

# 1. Check for local changes
if [[ ! -z $(git status -s) ]]; then
    echo "⚠️  Warning: You have uncommitted local changes."
    echo ""
    git status --short
    echo ""
    read -p "Do you want to stash changes and continue? (y/N): " confirm
    
    if [[ $confirm =~ ^[Yy]$ ]]; then
        git stash save "Auto-stash before pull $(date +'%Y-%m-%d %H:%M:%S')"
        stashed=true
    else
        echo "Update cancelled."
        exit 1
    fi
fi

# 2. Pull latest changes from remote repository
echo "Pulling latest changes from remote repository..."
git pull origin master

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Update completed!"
    
    # 3. Restore stashed changes if any
    if [ "$stashed" = true ]; then
        echo ""
        read -p "Do you want to restore stashed changes? (y/N): " restore
        if [[ $restore =~ ^[Yy]$ ]]; then
            git stash pop
        fi
    fi
else
    echo ""
    echo "❌ An error occurred during update."
    exit 1
fi
