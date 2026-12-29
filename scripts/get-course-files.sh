#!/bin/sh
# Downloads the course files into a new folder. For Mac and Linux.
# Run:  sh get-course-files.sh
set -eu

URL="${COURSE_ZIP_URL:-https://github.com/ravdy/ai-agents-fundamentals/archive/refs/heads/main.zip}"
FOLDER="ai-agents-fundamentals"

if [ -e "$FOLDER" ]; then
  echo "There is already a folder named $FOLDER here. Rename or move it, then run this again."
  exit 1
fi
for tool in curl unzip; do
  if ! command -v "$tool" >/dev/null 2>&1; then
    echo "This script needs $tool. Please use Code > Download ZIP on the GitHub page instead."
    exit 1
  fi
done

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading the course files..."
curl -fsSL "$URL" -o "$TMP/course.zip"
unzip -q "$TMP/course.zip" -d "$TMP/course"
mv "$TMP"/course/* "$FOLDER"

echo "Done. The files are in: $(pwd)/$FOLDER"
echo "Next: open README.md in that folder."
