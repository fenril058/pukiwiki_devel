#!/bin/bash

set -exu

# usage: REVISION=xxxxxxx VERSION=1.5.3 SUFFIX=rc2 ./pack.sh

echo REVISION: $REVISION

REV4=${REVISION:0:4}
echo $REV4

DIR=D$(date "+%Y%m%d-%H%M")

OUTPUT_DIR="_build_package_${VERSION}_${SUFFIX}"

./release.sh --git --zip --name pukiwiki-${VERSION}_utf8 \
  --utf8 --repo git://git.osdn.jp/gitroot/pukiwiki/pukiwiki.git \
  $REVISION

./release.sh --git --zip --name pukiwiki-${VERSION}_eucjp \
  --eucjp --repo git://git.osdn.jp/gitroot/pukiwiki/pukiwiki.git \
  $REVISION

cp -p pukiwiki-${VERSION}_utf8.zip pukiwiki-${VERSION}-${SUFFIX}-${REV4}_utf8.zip
cp -p pukiwiki-${VERSION}_eucjp.zip pukiwiki-${VERSION}-${SUFFIX}-${REV4}_eucjp.zip

mkdir $OUTPUT_DIR
mv *.zip $OUTPUT_DIR/

DATENOW=$(date +'%Y%m%d_%H%M')
mv pukiwiki-${VERSION}_utf8 _pukiwiki-${VERSION}_utf8_${DATENOW}
mv pukiwiki-${VERSION}_eucjp _pukiwiki-${VERSION}_eucjp_${DATENOW}

