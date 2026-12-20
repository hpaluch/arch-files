#!/bin/bash
set -xeuo pipefail
rm -rf ~/tmp/archiso-tmp
mkdir -p ~/tmp
cd $( dirname $0 )
mkarchiso -v -r -w ~/tmp/archiso-tmp -o isobuild `pwd`
exit 0
