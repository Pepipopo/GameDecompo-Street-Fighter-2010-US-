; Street Fighter 2010: The Final Fight (USA)
; Build: ca65 main.asm -o main.o && ld65 -C nes.cfg main.o -o out.nes

.include "constants.inc"

.segment "HEADER"
    .byte $4E,$45,$53,$1A,$08,$10,$40,$08,$00,$00,$00,$00,$00,$00,$00,$01

.include "prg00.asm"
.include "prg01.asm"
.include "prg02.asm"
.include "prg03.asm"
.include "prg04.asm"
.include "prg05.asm"
.include "prg06.asm"
.include "prg07.asm"
.include "prg08.asm"
.include "prg09.asm"
.include "prg10.asm"
.include "prg11.asm"
.include "prg12.asm"
.include "prg13.asm"
.include "prg14.asm"
.include "prg15.asm"

.segment "CHR"
    .incbin "chr.bin"
