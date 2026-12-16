#!/bin/bash

sjasmplus ./AUDIO/VT1-mfx.asm >/dev/null 2>&1

sjasmplus -exp=MusicPlayer.def ./AudioData.asm
sjasmplus -exp=MusicPlayer2.def ./AudioData2.asm

sjasmplus Main.asm
if [ $? -ne 0 ]; then
    exit 1
fi

cp *.bin ./ScrollNutter/ 2>/dev/null
cp *.nxb ./ScrollNutter/ 2>/dev/null
cp *.spr ./ScrollNutter/ 2>/dev/null
