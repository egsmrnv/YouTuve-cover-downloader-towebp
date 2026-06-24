#!/usr/bin/env bash

# ytcover - Download YouTube cover art and convert to WebP
# Usage: ./ytcover.sh <youtube_url>

set -e

if [ -z "$1" ]; then
    echo "Usage: $0 <youtube_url>"
    exit 1
fi

URL="$1"

# Extract Video ID using regex (supports youtu.be and youtube.com)
if [[ "$URL" =~ (youtu\.be/|v=)([^&]+) ]]; then
    VIDEO_ID="${BASH_REMATCH[2]}"
else
    echo "Error: Invalid YouTube URL"
    exit 1
fi

echo "Fetching cover for video ID: $VIDEO_ID"

DOWNLOAD_DIR="$HOME/Downloads"
mkdir -p "$DOWNLOAD_DIR"

TEMP_JPG="/tmp/ytcover_${VIDEO_ID}.jpg"
OUTPUT_WEBP="$DOWNLOAD_DIR/yt_cover_${VIDEO_ID}.webp"

# Download maxresdefault (highest resolution available usually)
# Fallback to hqdefault if maxresdefault doesn't exist
HTTP_CODE=$(curl -s -L -w "%{http_code}" -o "$TEMP_JPG" "https://img.youtube.com/vi/$VIDEO_ID/maxresdefault.jpg")

if [ "$HTTP_CODE" != "200" ]; then
    echo "Maxres default not found, trying hqdefault..."
    HTTP_CODE=$(curl -s -L -w "%{http_code}" -o "$TEMP_JPG" "https://img.youtube.com/vi/$VIDEO_ID/hqdefault.jpg")
    if [ "$HTTP_CODE" != "200" ]; then
        echo "Error: Failed to download thumbnail (HTTP $HTTP_CODE)"
        rm -f "$TEMP_JPG"
        exit 1
    fi
fi

# Check for a tool to convert to WebP
if command -v cwebp &> /dev/null; then
    echo "Converting with cwebp (optimized for web)..."
    # -q 80 is the sweet spot for web, -m 6 provides the best compression
    cwebp -q 80 -m 6 "$TEMP_JPG" -o "$OUTPUT_WEBP" -quiet
elif command -v ffmpeg &> /dev/null; then
    echo "Converting with ffmpeg (optimized for web)..."
    # -qscale 80 for quality, -compression_level 6 for best compression
    ffmpeg -i "$TEMP_JPG" -vcodec libwebp -lossless 0 -qscale 80 -compression_level 6 -y "$OUTPUT_WEBP" -loglevel error
else
    echo "Error: Neither 'cwebp' nor 'ffmpeg' found to perform WebP conversion."
    echo "To fix this, install webp or ffmpeg:"
    echo "  brew install webp    # (macOS)"
    echo "  sudo apt install webp # (Linux)"
    rm -f "$TEMP_JPG"
    exit 1
fi

rm -f "$TEMP_JPG"

echo "Successfully saved WebP cover to:"
echo "$OUTPUT_WEBP"
