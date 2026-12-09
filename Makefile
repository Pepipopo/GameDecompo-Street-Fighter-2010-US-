all: Street_Fighter_2010_US.nes

Street_Fighter_2010_US.nes: main.asm constants.inc prg*.asm chr.bin nes.cfg
	ca65 main.asm -o main.o
	ld65 -C nes.cfg main.o -o Street_Fighter_2010_US.nes

# no cc65? the bundled Python assembler builds the same ROM
pybuild:
	python3 tools/asm.py . Street_Fighter_2010_US.nes

clean:
	rm -f main.o Street_Fighter_2010_US.nes
