#!/bin/sh

set -e

# enable /bin/ash, /bin/sh, ash, sh
if [[ $1 != *sh ]]; then
    set -- fusion "$@"

    # default cwd
    mkdir -p package
    cd package
fi

exec "$@"