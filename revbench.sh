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

git log --oneline --reverse $fromrev^..$torev > $outfile
revs=$(cut -d' ' -f1 $outfile)

for rev in $revs; do
    echo >> $outfile
    echo revision $rev >> $outfile
    git checkout $rev
    make -C $builddir
    size $builddir/src/bytecode.o >> $outfile
    make EMACS=$builddir/src/emacs -C $benchdir
    sleep 1
    (cd $benchdir;
     $builddir/src/emacs -Q -batch -l bench.elc -f bench-run) >> $outfile
done
