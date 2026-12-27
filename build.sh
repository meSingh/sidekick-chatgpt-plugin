#!/bin/sh
# Builds the ZIP that is uploaded to the ChatGPT directory: dist/sidekick-chatgpt-plugin-<version>.zip.
# Refuses while the demo video is a placeholder. Pass a tag (v1.0.0) to also check it matches plugin.json.
set -e
cd "$(dirname "$0")"
if grep -q TODO plugin.json; then echo "plugin.json still has a TODO (the demo video URL)"; exit 1; fi
version=$(python3 -c "import json; print(json.load(open('plugin.json'))['version'])")
if [ -n "$1" ] && [ "$1" != "v$version" ]; then echo "The tag $1 does not match plugin.json's version $version"; exit 1; fi
mkdir -p dist
out="dist/sidekick-chatgpt-plugin-$version.zip"
rm -f "$out"
zip -r -X "$out" plugin.json mcp.json assets skills
echo "Built $out"
