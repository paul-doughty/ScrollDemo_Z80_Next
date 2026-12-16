#!/bin/bash

sjasmplus ./AUDIO/VT1-mfx.asm >/dev/null 2>&1

sjasmplus ./AudioData.asm --exp=MusicPlayer.def
sjasmplus ./AudioData2.asm --exp=MusicPlayer2.def

sjasmplus Main.asm
if [ $? -ne 0 ]; then
    exit 1
fi

cp *.bin ./ScrollNutter/ 2>/dev/null
cp *.nxb ./ScrollNutter/ 2>/dev/null
cp *.spr ./ScrollNutter/ 2>/dev/null
