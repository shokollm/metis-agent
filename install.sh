#!/bin/bash
# 🕵️ METIS Detective Agency — Install Script
#
# Usage: ./install.sh
# Installs cases and dependencies for the METIS Detective Agency skill.

set -e

echo "🕵️ METIS Detective Agency — Installing..."

# 1. Create cases directory
CASES_DIR="$HOME/.hermes/detective/cases"
mkdir -p "$CASES_DIR"

# 2. Copy cases
echo "📂 Installing cases..."
cp -r assets/cases/* "$CASES_DIR/"
echo "   ✅ Cases installed to $CASES_DIR"

# 3. Check for catimg (optional but recommended)
if ! command -v catimg &> /dev/null; then
    echo ""
    echo "⚠️  catimg not found. Image rendering will not work."
    echo "   Install with: sudo dnf install catimg  (Fedora)"
    echo "           or:  sudo apt install catimg   (Ubuntu/Debian)"
    echo "           or:  brew install catimg       (macOS)"
else
    echo "🖼️  catimg found — image rendering ready"
fi

# 4. Verify
echo ""
echo "📦 Installed cases:"
ls -1 "$CASES_DIR"

echo ""
echo "✅ Installation complete!"
echo ""
echo "To play:"
echo "  hermes skill:run $(dirname "$0")/detective/SKILL.md"
echo ""
echo "Or install the skill permanently:"
echo "  mkdir -p ~/.hermes/skills/metis-detective"
echo "  cp detective/SKILL.md ~/.hermes/skills/metis-detective/"
echo "  hermes skill:run metis-detective"
