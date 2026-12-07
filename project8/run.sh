#!/bin/bash
# Build and run proj08 for 2, 4, 6, 8 processors; results go to results.txt
# Usage: ./run.sh [np ...]     (default: 2 4 6 8)
cd "$(dirname "$0")" || exit 1

# 'module' is a shell function; load it if this non-interactive shell lacks it
if ! type module >/dev/null 2>&1; then
	for f in /etc/profile.d/modules.sh /usr/share/Modules/init/bash /etc/profile.d/lmod.sh; do
		[ -f "$f" ] && . "$f" && break
	done
fi

module load mpi/openmpi-x86_64 || { echo "module load failed" >&2; exit 1; }

make proj08 || exit 1

NPS=${@:-2 4 6 8}
: > results.txt
for np in $NPS; do
	# --oversubscribe lets you test more ranks than cores
	mpiexec --oversubscribe -np "$np" ./proj08 2>&1 | tee -a results.txt
done
echo "Wrote results.txt and plot.csv (plot.csv is from the last run)"
