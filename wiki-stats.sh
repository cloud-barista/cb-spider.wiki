#!/bin/bash
# CB-Spider Wiki Statistics and Information Display Script

echo "==================================="
echo "CB-Spider Wiki Statistics"
echo "==================================="
echo ""

# Total document count
total_docs=$(find . -name "*.md" -not -path "./.git/*" | wc -l)
echo "📄 Total documents: $total_docs"

# Total word count (approximate)
total_words=$(cat *.md 2>/dev/null | wc -w)
echo "📝 Total words: $total_words (approximate)"

# Recently modified files (top 10)
echo ""
echo "📅 Recently modified documents (top 10):"
find . -name "*.md" -not -path "./.git/*" -type f -printf '%T@ %p\n' | \
    sort -rn | \
    head -10 | \
    awk '{print $2}' | \
    sed 's|^\./||'

# Git information
echo ""
echo "==================================="
echo "Git Repository Information"
echo "==================================="
echo ""
echo "📍 Remote repository:"
git remote -v | head -2

echo ""
echo "🌿 Current branch:"
git branch -v

echo ""
echo "📊 Recent commits (top 5):"
git log --oneline -5

echo ""
echo "📈 Local status:"
git status --short | wc -l | xargs echo "  Changed files:"

echo ""
echo "==================================="
