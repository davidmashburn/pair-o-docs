#!/usr/bin/env bash
# pair-o-docs: fetch random Wikipedia articles for pun mining
# Usage: ./fetch_articles.sh [count] [output_dir]
#
# This script fetches N random Wikipedia articles and saves them as text files.
# Claude then processes each one through the pun-mining pipeline.

set -euo pipefail

COUNT=${1:-5}
[[ "$COUNT" =~ ^[1-9][0-9]*$ ]] || { echo "Expected a positive article count" >&2; exit 2; }
OUTPUT_DIR=${2:-$(mktemp -d)}
mkdir -p "$OUTPUT_DIR"

echo "=== Pair-o-docs: Fetching $COUNT random articles ==="
echo ""

FETCHED=0
ATTEMPTS=0
MAX_ATTEMPTS=$((COUNT * 3))  # allow retries for redirects/failures

while [ $FETCHED -lt $COUNT ] && [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
    ATTEMPTS=$((ATTEMPTS + 1))

    # Fetch random Wikipedia article via redirect
    RESULT=$(curl -fsSL --max-time 15 -w "\n%{url_effective}" "https://en.wikipedia.org/wiki/Special:Random" \
        -H "User-Agent: PairODocs/1.0 (educational pun research)" \
        2>/dev/null) || continue

    # Extract the final URL (last line)
    URL=${RESULT##*$'\n'}
    [[ "$URL" == https://en.wikipedia.org/wiki/* && "$URL" != */Special:Random ]] || continue
    # Extract the article title from URL
    TITLE=$(echo "$URL" | sed 's|.*/wiki/||' | sed 's|_| |g' | python3 -c "import sys, urllib.parse; print(urllib.parse.unquote(sys.stdin.read().strip()))" 2>/dev/null || echo "$URL")

    # Get content (everything except the URL line)
    CONTENT=${RESULT%$'\n'*}

    # Skip very short articles (stubs, disambiguation, lists)
    WORD_COUNT=$(echo "$CONTENT" | wc -w)
    if [ "$WORD_COUNT" -lt 200 ]; then
        echo "  [skip] '$TITLE' — too short ($WORD_COUNT words)"
        continue
    fi

    # Skip common low-quality patterns
    if echo "$TITLE" | grep -qiE "^(List of|Index of|Template:|Category:|Draft:)"; then
        echo "  [skip] '$TITLE' — list/template/meta page"
        continue
    fi

    FETCHED=$((FETCHED + 1))
    FILENAME=$(echo "$TITLE" | tr ' ' '_' | tr -cd 'a-zA-Z0-9_-' | head -c 80)
    OUTFILE="$OUTPUT_DIR/${FETCHED}_${FILENAME}.txt"

    # Save article with metadata header
    {
        echo "=== ARTICLE $FETCHED ==="
        echo "TITLE: $TITLE"
        echo "URL: $URL"
        echo "WORD_COUNT: $WORD_COUNT"
        echo "==="
        echo ""
        echo "$CONTENT"
    } > "$OUTFILE"

    echo "  [$FETCHED/$COUNT] $TITLE ($WORD_COUNT words)"
done

echo ""
echo "=== Fetched $FETCHED articles to $OUTPUT_DIR ==="
echo ""

if [ $FETCHED -lt $COUNT ]; then
    echo "WARNING: Only fetched $FETCHED of $COUNT requested articles after $ATTEMPTS attempts."
    echo "Some articles may have been too short or were list/template pages."
fi

# List files for Claude to process
echo "Files to process:"
ls -1 "$OUTPUT_DIR"/*.txt 2>/dev/null || echo "No files found."

[[ "$FETCHED" -eq "$COUNT" ]]
