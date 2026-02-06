#!/bin/bash
# URL encode colons in wiki links for GitHub wiki compatibility
for file in *.md; do
    echo "Fixing: $file"
    # Replace : with %3A in wiki links: [text](Page:Name) -> [text](Page%3AName)
    sed -i 's/](\([^)]*\):\([^)]*\))/](\1%3A\2)/g' "$file"
done
echo "Done! Colons encoded in wiki links."
