#!/bin/bash

set -exu

# usage: REVISION=xxxxxxx SUFFIX=rc2 ./pack.sh

echo REVISION: $REVISION

REV4=${REVISION:0:4}
echo $REV4

DIR=D$(date "+%Y%m%d-%H%M")

OUTPUT_DIR="_build_package_152_${SUFFIX}"

./release.sh --git --zip --name pukiwiki-1.5.2_utf8 \
  --utf8 --repo git://git.osdn.jp/gitroot/pukiwiki/pukiwiki.git \
  $REVISION

./release.sh --git --zip --name pukiwiki-1.5.2_eucjp \
  --eucjp --repo git://git.osdn.jp/gitroot/pukiwiki/pukiwiki.git \
  $REVISION

cp -p pukiwiki-1.5.2_utf8.zip pukiwiki-1.5.2-${SUFFIX}-${REV4}_utf8.zip
cp -p pukiwiki-1.5.2_eucjp.zip pukiwiki-1.5.2-${SUFFIX}-${REV4}_eucjp.zip

mkdir $OUTPUT_DIR
mv *.zip $OUTPUT_DIR/

