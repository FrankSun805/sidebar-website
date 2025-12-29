#!/bin/bash
# package_extension.sh

echo "📦 Packaging Sidebar Extension..."

# Define paths
SOURCE_DIR="../sidebar-extension"
DEST_DIR="./assets"
ZIP_NAME="sidebar-extension.zip"

# clean prev
rm -f "$DEST_DIR/$ZIP_NAME"

# Zip it
# -r: recursive
# -j: junk paths (no, we want structure? strictly speaking for 'Load Unpacked', we usually load the folder. 
# If we zip the *contents* of the folder, user unzips and gets files.
# If we zip the *folder*, user unzips and gets a folder. 
# Getting a folder is better.

cd "$SOURCE_DIR"
# Exclude git, system files, artifacts
zip -r "$ZIP_NAME" . -x "*.git*" "*.DS_Store" "*node_modules*" "*.gemini*"

# Move to website assets
mv "$ZIP_NAME" "../sidebar-website/$DEST_DIR/"

echo "✅ Extension packaged to sidebar-website/assets/$ZIP_NAME"
