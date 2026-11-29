#!/usr/bin/env bash
# this damn engine needs zips with no sparse files ("holes" in DOOM-speak), so I can't use bsdtar
NAME="VL_PureHyper"
_version=$(git tag --sort=-v:refname --list | grep '^[0-9.]*$' | head -n1)
_commits=$(git rev-list --count HEAD)
_short_commit_hash=$(git rev-parse --short=9 HEAD)
VERSION="${_version#'v'}+r${_commits}+g${_short_commit_hash}"
ADDONFILE="$NAME-$VERSION.pk3"
TMPDIR=$(mktemp -d)
WORKDIR=$PWD
pushd files
tar -cvf - . | tar -xf - -C $TMPDIR
popd
pushd $TMPDIR
zip -r $ADDONFILE .
mv $ADDONFILE $WORKDIR
popd
rm -rf $TMPDIR
