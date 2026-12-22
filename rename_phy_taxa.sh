#!/bin/bash

set -euo pipefail

# Usage:
#   rename_phy_taxa.sh INPUT.phy NAME_MAP.tsv OUTPUT.phy
#
# NAME_MAP.tsv:
#   old_name<TAB>new_name
#
# Example:
#   PemRAD2_g1174    MS-093_Tj
#   PemRAD2_g1175    MS-096_Tj

if [ "$#" -ne 3 ]; then
    echo "Usage: $0 INPUT.phy NAME_MAP.tsv OUTPUT.phy" >&2
    exit 1
fi

input_phy="$1"
map_file="$2"
output_phy="$3"

# Check input files.
if [ ! -f "$input_phy" ]; then
    echo "ERROR: PHYLIP file not found: $input_phy" >&2
    exit 1
fi

if [ ! -f "$map_file" ]; then
    echo "ERROR: mapping file not found: $map_file" >&2
    exit 1
fi

# Do not overwrite an existing output file.
if [ -e "$output_phy" ]; then
    echo "ERROR: output file already exists: $output_phy" >&2
    exit 1
fi

awk '
# Read mapping table first.
NR == FNR {
    # Remove Windows CR if the TSV is CRLF.
    sub(/\r$/, "")

    if (NF < 2) {
        print "ERROR: invalid mapping line: " $0 > "/dev/stderr"
        exit 1
    }

    old = $1
    new = $2

    if (old in map) {
        print "ERROR: duplicated old name: " old > "/dev/stderr"
        exit 1
    }

    if (new in used_new) {
        print "ERROR: duplicated new name: " new > "/dev/stderr"
        exit 1
    }

    map[old] = new
    used_new[new] = 1
    next
}

# Preserve the PHYLIP header unchanged.
FNR == 1 {
    print
    next
}

# Replace only the taxon name at the beginning of each sequence line.
{
    old = $1

    if (!(old in map)) {
        print "ERROR: no mapping found for taxon: " old > "/dev/stderr"
        error = 1
        next
    }

    sub(/^[^[:space:]]+/, map[old])
    print
    converted++
}

END {
    if (error) {
        exit 1
    }

    print "Renamed " converted " taxa." > "/dev/stderr"
}
' "$map_file" "$input_phy" > "$output_phy"

echo "Created: $output_phy"
