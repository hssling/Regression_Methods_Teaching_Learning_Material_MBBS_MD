#!/bin/bash

# Regression TLM Deployment Script
# This script helps deploy your teaching material to GitHub Pages

echo "🚀 Regression TLM Deployment Script"
echo "=================================="

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install git first."
    exit 1
fi

# Check if files exist
if [ ! -f "Regression_TLM_Complete.html" ]; then
    echo "❌ Regression_TLM_Complete.html not found in current directory"
    exit 1
fi

echo "📁 Current directory: $(pwd)"
echo "📄 Files to deploy:"
ls -la *.html *.csv *.md 2>/dev/null || echo "No additional files found"

# Get GitHub username
read -p "Enter your GitHub username: " GITHUB_USER

if [ -z "$GITHUB_USER" ]; then
    echo "❌ GitHub username is required"
    exit 1
fi

REPO_NAME="Regression_Methods_Teaching_Learning_Material_MBBS_MD"
REPO_URL="https://github.com/$GITHUB_USER/$REPO_NAME.git"

echo ""
echo "🔧 Deployment Configuration:"
echo "   GitHub User: $GITHUB_USER"
echo "   Repository: $REPO_NAME"
echo "   URL: $REPO_URL"
echo ""

# Confirm
read -p "Continue with deployment? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Deployment cancelled."
    exit 0
fi

# Initialize git if not already done
if [ ! -d ".git" ]; then
    echo "📝 Initializing git repository..."
    git init
    git add .
    git commit -m "Initial commit: Regression Methods TLM"
else
    echo "📝 Git repository already exists. Adding files..."
    git add .
    git commit -m "Update: Regression Methods TLM" || echo "No changes to commit"
fi

# Create GitHub repository (requires GitHub CLI or manual creation)
echo ""
echo "📋 Next Steps:"
echo "=============="
echo ""
echo "1. Create a new repository on GitHub:"
echo "   • Go to: https://github.com/new"
echo "   • Repository name: $REPO_NAME"
echo "   • Make it public"
echo "   • Do NOT initialize with README"
echo ""
echo "2. Add the remote and push:"
echo "   git remote add origin $REPO_URL"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. Enable GitHub Pages:"
echo "   • Go to repository Settings → Pages"
echo "   • Source: 'Deploy from a branch'"
echo "   • Branch: 'main' → Save"
echo ""
echo "4. Your live site will be:"
echo "   https://$GITHUB_USER.github.io/$REPO_NAME/Regression_TLM_Complete.html"
echo ""
echo "5. Share on academic networks:"
echo "   • LinkedIn: 'Created interactive TLM on regression methods'"
echo "   • ResearchGate: Upload as educational resource"
echo "   • Academia.edu: Share with medical education community"
echo ""
echo "🎉 Deployment script completed!"
echo "   Your teaching material is ready for the world! 🌍"
