#!/bin/bash

# docker run -it --rm -v ${PWD}:/app -w /app mcr.microsoft.com/dotnet/sdk:8.0 bash
# apt-get update && apt-get install -y dos2unix
# dos2unix diff3Loop.sh
# ./diff3Loop.sh

for meno in */; do
    meno=${meno%/}

    OUTDIR="$meno/diff3"
    mkdir -p "$OUTDIR"

    for dir in $(ls -d "$meno"/* | sort -V); do
        if [ -d "$dir" ]; then
            n=$(basename "$dir")

            base="$dir/base${n}.xml"
            left="$dir/left${n}.xml"
            right="$dir/right${n}.xml"

            if [[ -f "$base" && -f "$left" && -f "$right" ]]; then
                outfile="$OUTDIR/mergedResult${n}.xml"

                diff3 -m "$left" "$base" "$right" > "$outfile"

                echo "vytvorene: $outfile"
            fi
        fi
    done
done