# Scrollnutter Demo

**by Rusty Pixels**

All code by Michael (Flash) Ware and Jim Bagley

## Note

- This demo is designed to run at 50hz (PAL)
- You will need a core of 10.26 or higher

## Building and Running on Linux

### Prerequisites

The build and emulation scripts expect sjasmplus and CSpect to be accessible via symbolic links in `/usr/bin`:

- `/usr/bin/sjasmplus` → points to the sjasmplus installation
- `/usr/bin/CSpect.exe` → points to the CSpect installation

The actual tool installations should be located in `/home/pdi1158/dev/` directories.

### Build the Project

Run the build script:

```bash
./make.sh
```

This will:
1. Compile the audio data (`VT1-mfx.asm`)
2. Export music player definitions
3. Compile the main assembly (`Main.asm`)
4. Copy the generated `.bin`, `.nxb`, and `.spr` files to `ScrollNutter/`

### Run the Emulator

Launch the emulator with the compiled snapshot:

```bash
./emul.sh
```

This will start CSpect with `ScrollNutter.sna` and display the demo.

`emul.sh` launches CSpect with `TERM=dumb` because Mono cannot read oversized
modern `xterm` terminfo entries and requires entries smaller than 4K.

## Original Info

Tools used in the creation of this demo are SjasmPlus and CSpect, along with Sublime Text 3 as an IDE.

We would suggest the same route for all who want to make use of the code contained in this demo. So, install ST3 (trial is fine) and then add the Z80 profile to it. This is included in the TOOLS directory, extract and follow the readme. Any problems, then please post.

We do hope you can make use of this demo. Combine it with the New Years demo, and you have a lot of tools to get you going on most projects.

## Contact

Any problems, then please post in the Spectrum Next facebook group. We are always (well, mostly) happy to help.
