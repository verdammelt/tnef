#!/bin/sh

tnef=$TNEF
test=`basename $0 .test`

check_test_files () {
    for f in `cat $srcdir/datafiles/$test.list`
    do
      check_test_full "$test.dir/$f"                      \
                      "$srcdir/baselines/$f.baseline"     \
                      "$f.diff"
    done
}

mktestdir () { 
    mkdir $test.dir
}

cleanup () {
    rm -rf $test.dir
}

run_test () {
    check_exists $srcdir/datafiles/$test.tnef
    check_exists $srcdir/datafiles/$test.list
    $tnef --debug --directory ./$test.dir \
	--save-body=$test-body $TEST_EXTRA_ARGS \
        $srcdir/datafiles/$test.tnef > $test.output \
	2> $test.error
    if [ -f $test.error ]; then
	cat $test.error >> $test.output
	rm -f $test.error
    fi
    normalize_paths $test.output
    check_test_full $test.output                        \
                    $srcdir/baselines/$test.baseline    \
                    $test.diff
    check_test_files
}
