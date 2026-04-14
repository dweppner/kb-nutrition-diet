#!/bin/bash
NAME="Nutrition & Diet"
DESC="Macronutrients, micronutrients, dietary patterns, anti-inflammatory approaches, "

echo "{"
echo "  \"version\": 1,"
echo "  \"name\": \"$NAME\","
echo "  \"description\": \"$DESC\","
echo "  \"files\": ["

first=true
find . -path '*/sources/*.md' -type f | sort | while read -r file; do
  path="${file#./}"
  hash=$(shasum -a 256 "$file" | cut -d' ' -f1)
  if [ "$first" = true ]; then
    first=false
  else
    echo ","
  fi
  printf '    {"path": "%s", "sha256": "%s"}' "$path" "$hash"
done

echo ""
echo "  ]"
echo "}"
