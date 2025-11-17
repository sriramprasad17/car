#!/bin/bash

# Script to create GitHub repository and push code
# Usage: ./create-github-repo.sh <github-username> <github-token>

REPO_NAME="car"
GITHUB_USER=${1:-""}
GITHUB_TOKEN=${2:-""}

if [ -z "$GITHUB_USER" ] || [ -z "$GITHUB_TOKEN" ]; then
    echo "Usage: ./create-github-repo.sh <github-username> <github-token>"
    echo ""
    echo "To get a GitHub token:"
    echo "1. Go to https://github.com/settings/tokens"
    echo "2. Generate new token (classic)"
    echo "3. Select 'repo' scope"
    exit 1
fi

echo "Creating GitHub repository: $REPO_NAME..."

# Create repository via GitHub API
RESPONSE=$(curl -s -X POST \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/user/repos \
  -d "{\"name\":\"$REPO_NAME\",\"description\":\"Car Rental Management System Backend\",\"private\":false}")

# Check if repository was created successfully
if echo "$RESPONSE" | grep -q '"name"'; then
    echo "✅ Repository created successfully!"
    
    # Add remote and push
    git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"
    git branch -M main
    git push -u origin main
    
    echo ""
    echo "🎉 Repository pushed to: https://github.com/$GITHUB_USER/$REPO_NAME"
else
    echo "❌ Error creating repository:"
    echo "$RESPONSE" | grep -o '"message":"[^"]*"' || echo "$RESPONSE"
    exit 1
fi

