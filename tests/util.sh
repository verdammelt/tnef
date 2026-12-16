#!/bin/sh

# Tests run in the build directory: outputs, diffs and scratch files
# are written there, while baselines and data files are read from
# $srcdir.  $TNEF (set by the Makefile) is the tnef binary.

# parameters:
#   output
#   baseline
#   diff
check_test_full () {
    diff --ignore-space-change "$1" "$2" > "$3" 2>&1
    if [ $? -ne 0 ]; then
        echo "\'diff \"$1\" \"$2\" > \"$3\"\' -- Test Failed!"
        exit 1
    fi
}

# Rewrite the build-specific $TNEF and $srcdir paths in an output file
# to the in-tree paths the baselines were recorded with.
#
# parameters:
#   output
normalize_paths () {
    tnef_re=`echo "$TNEF" | sed -e 's/[]\/$*.^[]/\\\\&/g'`
    srcdir_re=`echo "$srcdir/" | sed -e 's/[]\/$*.^[]/\\\\&/g'`
    if LC_ALL=C sed -e "s/$tnef_re/.\/..\/..\/src\/tnef/g" \
        -e "s/$srcdir_re/.\//g" "$1" > "$1.tmp"; then
        mv "$1.tmp" "$1"
    else
        rm -f "$1.tmp"
        echo "Could not normalize paths in $1.  Test Failed!"
        exit 1
    fi
}

check_test () {
    normalize_paths $1.output
    check_test_full $1.output $srcdir/$1.baseline $1.diff
}

check_exists () {
    if [ ! -f $1 ]; then
        echo "$1 does not exist.  Test Failed!"
        exit 1
    fi
}

check_file () {
    check_exists $1
    check_test_full $1 $srcdir/$1.baseline $1.diff
}
