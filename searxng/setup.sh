#!/bin/sh
# Create searxng/searxng.env with a random SEARXNG_SECRET (once; kept on
# later runs). The file is not committed.
set -eu
cd "$(dirname "$0")"
if [ ! -s searxng.env ]; then
    umask 077
    printf 'SEARXNG_SECRET=%s\n' "$(openssl rand -hex 32)" > searxng.env
    echo "created searxng/searxng.env"
else
    echo "searxng/searxng.env exists, kept"
fi
