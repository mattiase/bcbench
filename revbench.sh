#!/bin/bash

fromrev=$1                      # first revision
torev=$2                        # last revision
builddir=$3                     # Emacs build directory
benchdir=$4                     # benchmark directory
outfile=$5                      # output result file

set -o errexit

test -f lisp/subr.el || (echo "cwd is no Emacs source dir"; exit 1)
test -f $builddir/src/Makefile || (echo "wrong build dir: $builddir"; exit 1)
test -f $benchdir/bench.el || (echo "wrong bench dir: $benchdir"; exit 1)

buildlog=revbench-build.log
rm -f $buildlog

git log --oneline --reverse $fromrev^..$torev | sed 's/^/;; /' > $outfile
revs=$(cut -d' ' -f2 $outfile)

i=1
for rev in $revs; do
    echo "Test #$i ($rev)"
    i=$(($i + 1))
    echo >> $outfile
    echo "((revision \"$rev\")" >> $outfile
    git checkout $rev
    echo "building Emacs $rev"
    make -C $builddir >>$buildlog 2>&1
    size=$(size $builddir/src/bytecode.o | tail -1 | awk '{print $1}')
    echo " (textsize $size)" >> $outfile
    make EMACS=$builddir/src/emacs -C $benchdir >>$buildlog 2>&1
    sleep 1
    (cd $benchdir;
     $builddir/src/emacs -Q -batch -l bench.elc -f bench-run) >> $outfile
    echo ")" >> $outfile
done

git checkout $torev
