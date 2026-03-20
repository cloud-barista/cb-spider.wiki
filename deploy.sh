#!/bin/bash
# CB-Spider Wiki Deployment Script

echo "==================================="
echo "CB-Spider Wiki Deployment Script"
echo "==================================="
echo ""

# 1. Check for remote changes
echo "1. Checking for remote changes..."
git fetch origin

# 2. Check for local changes
echo ""
echo "2. Checking for local changes..."
if [[ -z $(git status -s) ]]; then
    echo "   No changes detected."
    exit 0
fi

echo ""
echo "Changed files:"
git status --short

# 3. User confirmation
echo ""
read -p "Do you want to commit and deploy the changes? (y/N): " confirm

if [[ ! $confirm =~ ^[Yy]$ ]]; then
    echo "Deployment cancelled."
    exit 0
fi

# 4. Get commit message
echo ""
read -p "Enter commit message: " commit_message

if [[ -z "$commit_message" ]]; then
    commit_message="Update documentation $(date +'%Y-%m-%d %H:%M:%S')"
fi

# 5. Git add
echo ""
echo "3. Staging changes..."
git add .

# 6. Commit
echo "4. Creating commit..."
git commit -m "$commit_message"

# 7. Push
echo "5. Deploying to remote repository..."
git push origin master

echo ""
echo "✅ Deployment completed!"
echo "   View Wiki: https://github.com/cloud-barista/cb-spider/wiki"
