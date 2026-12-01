#!/bin/sh
# Chromium uses system libraries instead of the Python bundle's libraries.
if [ "${LD_LIBRARY_PATH_ORIG+x}" = x ]; then
    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH_ORIG"
else
    unset LD_LIBRARY_PATH
fi
if [ -n "${CHROME_LOG_FILE:-}" ]; then
    set -- --enable-logging "$@"
fi
exec "${0%/*}/chrome" "$@"
