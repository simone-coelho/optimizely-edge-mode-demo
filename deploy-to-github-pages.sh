#!/bin/bash

# GitHub Pages Deployment Script for Edge Mode Demo
# This script creates and deploys the demo pages to GitHub Pages

echo "🚀 GitHub Pages Deployment for Edge Mode Demo"
echo "============================================"

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    exit 1
fi

# Check if we're in the right directory
if [ ! -f "index.html" ]; then
    echo "❌ index.html not found. Please run this script from the edge-mode-demo-pages directory."
    exit 1
fi

# Get GitHub username
read -p "Enter your GitHub username: " GITHUB_USER
read -p "Enter repository name (e.g., edge-mode-demo): " REPO_NAME

echo ""
echo "📝 Configuration:"
echo "  GitHub User: $GITHUB_USER"
echo "  Repository: $REPO_NAME"
echo "  Pages URL: https://$GITHUB_USER.github.io/$REPO_NAME/"
echo ""

read -p "Is this correct? (y/n): " CONFIRM
if [ "$CONFIRM" != "y" ]; then
    echo "Cancelled."
    exit 0
fi

# Initialize git repository
echo "📦 Initializing git repository..."
git init

# Add all files
echo "📁 Adding files..."
git add .

# Create initial commit
echo "💾 Creating commit..."
git commit -m "Initial commit: Edge Mode demo pages with three variations"

# Add GitHub remote
echo "🔗 Adding GitHub remote..."
git remote add origin "https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo ""
echo "📋 Next steps:"
echo "1. Create a new repository on GitHub:"
echo "   https://github.com/new"
echo "   Name: $REPO_NAME"
echo "   Make it public"
echo "   Do NOT initialize with README"
echo ""
echo "2. Push the code:"
echo "   git push -u origin main"
echo ""
echo "3. Enable GitHub Pages:"
echo "   - Go to: https://github.com/$GITHUB_USER/$REPO_NAME/settings/pages"
echo "   - Source: Deploy from a branch"
echo "   - Branch: main"
echo "   - Folder: / (root)"
echo "   - Click Save"
echo ""
echo "4. Your demo will be available at:"
echo "   https://$GITHUB_USER.github.io/$REPO_NAME/"
echo ""
echo "5. Update your Optimizely feature flags with these URLs:"
echo "   Control: https://$GITHUB_USER.github.io/$REPO_NAME/index.html"
echo "   Variation A: https://$GITHUB_USER.github.io/$REPO_NAME/homepage-v1.html"
echo "   Variation B: https://$GITHUB_USER.github.io/$REPO_NAME/homepage-v2.html"