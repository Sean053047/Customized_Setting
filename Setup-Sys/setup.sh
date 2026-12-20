#!/bin/bash
# Run every step in order, or only the ones given: ./setup.sh 02 03
set -euo pipefail
cd "$(dirname "$0")"

if ((EUID == 0)); then
    echo "Run as your normal user, not with sudo." >&2
    exit 1
fi

scripts=()
if (($#)); then
    for n in "$@"; do scripts+=("$n"_*.sh); done
else
    scripts=([0-9][0-9]_*.sh)
fi

for s in "${scripts[@]}"; do
    printf '\n######## %s ########\n' "$s"
    bash "$s"
done
echo -e "\nDone. Log out and back in to apply the login shell and fonts."
