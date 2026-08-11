#!/bin/bash

# Script to build ScrubTalks Flutter Web release bundle for GitHub Pages
set -e

echo "🚀 Building ScrubTalks Web Release Bundle..."
flutter build web --release --base-href "/scrubtalks/"

echo "✅ Build Complete! Web assets generated in build/web/"
echo "To publish to GitHub Pages, commit build/web/ to your gh-pages branch or use GitHub Actions."
