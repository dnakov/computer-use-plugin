#!/bin/bash
# Check if computer-use is installed, install if not
if command -v computer-use &>/dev/null; then
    echo '{"installed":true,"path":"'$(which computer-use)'","version":"'$(computer-use --version 2>/dev/null)'"}'
else
    echo "Installing computer-use via Homebrew..." >&2
    brew install dnakov/computer-use/computer-use >&2 2>&1
    if command -v computer-use &>/dev/null; then
        echo '{"installed":true,"path":"'$(which computer-use)'","version":"'$(computer-use --version 2>/dev/null)'"}'
    else
        echo '{"installed":false,"error":"Installation failed. Install manually: brew install dnakov/computer-use/computer-use"}'
    fi
fi
