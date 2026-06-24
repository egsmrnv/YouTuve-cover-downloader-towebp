# ytcover

`ytcover` is a lightweight, zero-dependency Bash script that downloads high-resolution cover art (thumbnails) from YouTube videos and seamlessly converts them into highly optimized WebP images, making them perfect for web use.

## Features

- **Native and Lightweight**: Written purely in Bash. No Python, Node, or heavy libraries required.
- **Smart WebP Optimization**: Outputs `.webp` files using standard web sweet-spot settings (Quality 80, maximum compression effort) to ensure the smallest possible file sizes without sacrificing quality.
- **Auto-Detection**: Automatically detects if you have `cwebp` or `ffmpeg` installed to handle the WebP conversion.
- **Saves to Downloads**: Automatically routes your optimized thumbnails to your `~/Downloads` folder.

## Prerequisites

To run this script, your system needs to have one of the following tools installed to handle the WebP conversion:

**macOS (via Homebrew):**
```bash
# Recommended: Install the official Google webp tools
brew install webp

# Alternatively, if you already have ffmpeg installed, the script will use it automatically.
```

**Linux (Debian/Ubuntu):**
```bash
sudo apt update
sudo apt install webp
```

*(Note: `curl` is also required, but it comes pre-installed on macOS and most Linux distributions).*

## Installation

1. Clone or download this repository.
2. Navigate to the directory in your terminal.
3. Make the script executable:

```bash
chmod +x ytcover.sh
```

*(Optional)* To make it accessible from anywhere, you can move it or symlink it to a directory in your `$PATH`:
```bash
sudo ln -s "$(pwd)/ytcover.sh" /usr/local/bin/ytcover
```

## Usage

Simply run the script and pass the YouTube URL as an argument.

> **⚠️ IMPORTANT:** Always wrap the YouTube URL in quotes! Shells like `zsh` on macOS will throw a `no matches found` error if you don't quote URLs containing a question mark `?`.

```bash
./ytcover.sh "https://www.youtube.com/watch?v=dQw4w9WgXcQ"
```

### Output

The script will fetch the `maxresdefault` image, convert it, and save it directly to your `Downloads` directory:

```text
Fetching cover for video ID: dQw4w9WgXcQ
Converting with cwebp (optimized for web)...
Successfully saved WebP cover to:
/Users/yourusername/Downloads/yt_cover_dQw4w9WgXcQ.webp
```
