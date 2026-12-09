; ========================================================================
; PRG bank 14 (8 KB)  file offset $1C010  runs at $C000-$DFFF  [fixed]
; ========================================================================
.segment "PRG14"


; Map prg_bank_8000 ($A0) at $8000 (R6) and prg_bank_A000 ($A1) at $A000 (R7).
; $A2/$A3 handle an NMI that lands in the middle of a switch.
apply_prg_banks:
    inc $A2
loc_C002:
    lda #$06
    sta mmc3_select_shadow
    sta MMC3_BANK_SELECT
    lda prg_bank_8000
    sta MMC3_BANK_DATA
    lda #$07
    sta mmc3_select_shadow
    sta MMC3_BANK_SELECT
    lda prg_bank_A000
    sta MMC3_BANK_DATA
    lda $A3
    bne loc_C021
    dec $A2
    rts
loc_C021:
    txa
    pha
    tya
    pha
    jsr sub_C607
    pla
    tay
    pla
    tax
    lda #$00
    sta $A3
    beq loc_C002

; Rewrite MMC3 registers R0-R5 (CHR banks) from the copy at $0100-$0105.
restore_mmc3_regs:
    ldx #$00
loc_C034:
    stx MMC3_BANK_SELECT
    lda $0100,x
    sta MMC3_BANK_DATA
    inx
    cpx #$06
    bne loc_C034
    rts

; Wait for the next NMI, then read the pads: $10/$11 held, $12/$13 newly pressed, $14/$15 previous.
wait_frame:
    lda #$00
    sta nmi_done
loc_C047:
    lda nmi_done
    beq loc_C047
    lda pad1_held
    sta pad1_prev
    lda pad2_held
    sta pad2_prev
    jsr read_joypads
    lda pad1_held
    eor pad1_prev
    and pad1_held
    sta pad1_pressed
    lda pad2_held
    eor pad2_prev
    and pad2_held
    sta pad2_pressed
    rts

sub_C067:
    jsr wait_frame
    lda $2B
    bne loc_C077
    jsr sub_C150
    jsr sub_D2C6
    jsr $BFEE                   ; target in a switchable bank
loc_C077:
    jmp select_game_banks

; Map banks 12/13 (main game logic) at $8000/$A000.
select_game_banks:
    ldx #$0C
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    rts

sub_C085:
    jsr sub_D6AA
    jmp select_game_banks

sub_C08B:
    jsr sub_D6AA
    lda #$05
    sta prg_bank_8000
    jmp apply_prg_banks
loc_C095:
    ldx #$0A
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    rts

sub_C0A0:
    jsr sub_D6AA
    jmp loc_C095

sub_C0A6:
    ldx area
    ldy dat_C0CB,x
    bne loc_C0AE
    rts
loc_C0AE:
    lda dat_C0E2,y
    sta $00
    ldx #$00
loc_C0B5:
    lda $0200,x
    cmp $00
    bcc loc_C0C4
    lda $0202,x
    ora #$20
    sta $0202,x
loc_C0C4:
    inx
    inx
    inx
    inx
    bne loc_C0B5
    rts
dat_C0CB:
    .byte $00,$00,$00,$00,$00,$00,$02,$00,$01,$00,$00,$01,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00
dat_C0E2:
    .byte $00,$90,$A8

sub_C0E5:
    jsr sub_C150
    jsr $BFFA                   ; target in a switchable bank
    jmp select_game_banks

sub_C0EE:
    jsr sub_C150
    jsr $BFFD                   ; target in a switchable bank
    jmp select_game_banks

sub_C0F7:
    jsr sub_C150
    jsr b11_sub_BFF4
    jmp select_game_banks

sub_C100:
    jsr sub_C150
    jsr $BFF7                   ; target in a switchable bank
    jmp select_game_banks

sub_C109:
    lda $A7
    sta prg_bank_8000
    lda #$0B
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b11_sub_BFF1
    jmp select_game_banks

sub_C11A:
    jsr sub_C150
    jsr b10_sub_9BD0
    jmp select_game_banks

sub_C123:
    jsr sub_C150
    jsr b10_sub_9BD3
    jmp select_game_banks

; (not executed during recorded play)
sub_C12C:
    jsr sub_C150
    jsr $9BD6                   ; target in a switchable bank
    jmp select_game_banks

; (not executed during recorded play)
sub_C135:
    jsr sub_C150
    jsr $9BD9                   ; target in a switchable bank
    jmp select_game_banks

; (not executed during recorded play)
sub_C13E:
    jsr sub_C150
    jsr $9BDC                   ; target in a switchable bank
    jmp select_game_banks

sub_C147:
    jsr sub_C150
    jsr b10_sub_9BDF
    jmp select_game_banks

sub_C150:
    pha
    txa
    pha
    tya
    pha
    ldx #$0A
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    pla
    tay
    pla
    tax
    pla
    rts

sub_C165:
    lda #$05
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b05_sub_9300
    jmp select_game_banks

sub_C172:
    jsr sub_DE54
    jmp select_game_banks

sub_C178:
    jsr sub_DE46
    jmp select_game_banks

; Read both controllers (P2 into $11, P1 into $10). Bits: A=$01 B=$02 Select=$04 Start=$08
; Up=$10 Down=$20 Left=$40 Right=$80.
read_joypads:
    ldx #$01
    stx JOY1
    dex
    stx JOY1
    inx
loc_C188:
    ldy #$08
loc_C18A:
    lda JOY1,x
    sta pad1_pressed
    lsr a
    ora pad1_pressed
    lsr a
    ror pad1_held,x
    dey
    bne loc_C18A
    dex
    bpl loc_C188
    rts

; Queue sound/music id A (16-entry queue at $03D8, length in $4B).
queue_sound:
    ldy sound_queue_len
    cpy #$10
    beq loc_C1A7
    sta sound_queue,y
    inc sound_queue_len
loc_C1A7:
    rts
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01
    .byte $01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00,$00,$00,$00,$00
    .byte $00,$01,$01,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

sub_C1E8:
    ldx #$00
    lda #$F8
loc_C1EC:
    sta $0200,x
    inx
    bne loc_C1EC
    rts

sub_C1F3:
    lda $B8
    ora $B9
    ora $BA
    bne loc_C1FE
    jmp sub_D4F5
loc_C1FE:
    lda $0429
    bpl loc_C208
    and #$20
    beq loc_C208
    rts
loc_C208:
    lda $85
    bne loc_C247
    sec
    lda $B7
    sbc #$01
    sta $B7
    bcs loc_C247
    lda #$40
    sta $B7
    php
    lda $B9
    cmp #$01
    bne loc_C22B
    lda $B8
    ora $BA
    bne loc_C22B
    lda #$32
    jsr queue_sound
loc_C22B:
    lda $B6
    ora #$80
    sta $B6
    ldx #$00
loc_C233:
    plp
    lda $B8,x
    sbc #$00
    sta $B8,x
    bcs loc_C247
    lda #$09
    sta $B8,x
    php
    inx
    cpx #$03
    bne loc_C233
    plp
loc_C247:
    rts

sub_C248:
    lda ppuctrl_shadow
    and #$7F
    sta ppuctrl_shadow
    sta PPUCTRL
    rts

sub_C252:
    lda ppuctrl_shadow
    ora #$80
    sta ppuctrl_shadow
    sta PPUCTRL
    rts

sub_C25C:
    lda ppumask_shadow
    and #$E1
    sta ppumask_shadow
    sta PPUMASK
    rts

sub_C266:
    lda ppumask_shadow
    ora #$1E
    sta ppumask_shadow
    sta PPUMASK
    rts

; NMI: sprite DMA, PPU upload jobs, palette, scroll, then the MMC3 scanline IRQ setup
; (the HUD split). Game logic runs in the main loop, which syncs on wait_frame.
nmi:
    php
    pha
    txa
    pha
    tya
    pha
    lda nmi_done
    beq loc_C28A
loc_C27A:
    lda PPUSTATUS
    lda $37
    sta PPUSCROLL
    lda $38
    sta PPUSCROLL
    jmp loc_C2EF
loc_C28A:
    lda PPUSTATUS
    lda ppuctrl_shadow
    and #$7F
    sta PPUCTRL
    lda ppumask_shadow
    and #$E7
    sta PPUMASK
    lda #$00
    sta OAMADDR
    lda #$02
    sta OAMDMA
    lda $0300
    ora $44
    bne loc_C2B9
    ldx $68
    beq loc_C2B6
    jsr sub_C764
    jmp loc_C2BC
loc_C2B6:
    jsr sub_C7B8
loc_C2B9:
    jsr upload_palette
loc_C2BC:
    jsr sub_C64A
    lda $56
    bpl loc_C2CA
    inc nmi_done
    inc frame_counter
    jmp loc_C27A
loc_C2CA:
    lda $1C
    bne loc_C2DD
    lda ppuctrl_shadow
    and #$FD
    sta ppuctrl_shadow
    lda $1B
    and #$01
    asl a
    ora ppuctrl_shadow
    sta ppuctrl_shadow
loc_C2DD:
    lda $18
    sta PPUSCROLL
    sta $37
    lda $1A
    sta PPUSCROLL
    sta $38
    inc frame_counter
    inc nmi_done
loc_C2EF:
    ldx $39
    lda dat_C3E8,x
    sta MMC3_IRQ_LATCH
    sta MMC3_IRQ_RELOAD
    ldy $A6
    sta MMC3_IRQ_DISABLE,y
    lda tbl_C3D2,x
    sta irq_vector
    lda tbl_C3DD,x
    sta $AF
    lda ppumask_shadow
    and #$F9
    sta PPUMASK
    lda ppuctrl_shadow
    sta PPUCTRL
    jsr restore_mmc3_regs
    tsx
    lda $0107,x
    sta $58
    lda $0106,x
    sta $57
    lda #$C3
    sta $0107,x
    lda #$34
    sta $0106,x
    pla
    tay
    pla
    tax
    pla
    plp
    rti
loc_C334:
    php
    php
    php
    pha
    txa
    pha
    tya
    pha
    tsx
    sec
    lda $57
    sbc #$01
    sta $0105,x
    lda $58
    sbc #$00
    sta $0106,x
    jsr sub_C607
    lda $04A0
    eor $B0
    adc frame_counter
    lsr a
    sta $B0
    pla
    tay
    pla
    tax
    pla
    plp
    rts
dat_C360:
    .byte $F3,$F2,$F1,$F0,$E7,$E6,$E5,$E4,$D7,$D6,$D5,$D4,$C7,$C6,$C5,$C4
    .byte $F1,$F2,$F1,$F0,$E5,$E6,$E5,$E4,$D5,$D6,$D5,$D4,$C5,$C6,$C5,$C4
    .byte $F3,$F2,$F1,$F2,$E7,$E6,$E5,$E6,$D7,$D6,$D5,$D6,$C7,$C6,$C5,$C6
    .byte $F1,$F2,$F1,$F2,$E5,$E6,$E5,$E6,$D5,$D6,$D5,$D6,$C5,$C6,$C5,$C6
dat_C3A0:
    .byte $00,$00,$00,$00,$00,$00,$03,$03,$03,$03,$03,$03,$03,$02,$02,$02
    .byte $02,$02,$02,$02,$02,$01,$01,$01,$01,$01,$01,$04,$04,$04,$04,$04
    .byte $04

; MMC3 scanline IRQ. Dispatches through the pointer in $AE/$AF.
irq:
    pha
    txa
    pha
    tya
    pha
    sta MMC3_IRQ_DISABLE
    sta MMC3_IRQ_ENABLE
    jmp (irq_vector)

sub_C3CF:
    nop
    nop
    rts
tbl_C3D2:
    .byte <loc_C3F3,<loc_C444,<loc_C496,<loc_C4CF,<loc_C4EE,<loc_C51A
    .byte $2F,$83,$A7,$E0,$45
tbl_C3DD:
    .byte >loc_C3F3,>loc_C444,>loc_C496,>loc_C4CF,>loc_C4EE,>loc_C51A
    .byte $C5,$C5,$C5,$C5,$C5
dat_C3E8:
    .byte $BF,$8F,$17,$8F,$17,$3F,$71,$DF,$BA,$8F,$71
loc_C3F3:
    sta MMC3_IRQ_DISABLE
    ldx #$0B
    ldy #$02
    lda $1C
    and #$01
    beq loc_C404
    ldx #$07
    ldy #$01
loc_C404:
    lda PPUSTATUS
    stx PPUADDR
    lda #$00
    sta PPUADDR
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    tya
    ora ppuctrl_shadow
    sta PPUCTRL
    lda ppumask_shadow
    and #$EF
    sta PPUMASK
    ldx #$00
    stx MMC3_BANK_SELECT
    lda #$70
    sta MMC3_BANK_DATA
    inx
    stx MMC3_BANK_SELECT
    lda #$72
    sta MMC3_BANK_DATA
    lda mmc3_select_shadow
    sta MMC3_BANK_SELECT
loc_C43E:
    pla
    tay
    pla
    tax
    pla
    rti
loc_C444:
    lda #$17
    sta MMC3_IRQ_LATCH
    jsr sub_C3CF
    lda PPUSTATUS
    lda #$02
    sta PPUADDR
    lda #$40
    sta PPUADDR
    lda $4E
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    lda $2B
    bne loc_C474
    clc
    lda $4D
    adc #$90
    sta $4D
    lda $4E
    adc #$00
    sta $4E
loc_C474:
    lda #<loc_C47F
    sta irq_vector
    lda #>loc_C47F
    sta $AF
    jmp loc_C43E
loc_C47F:
    lda #$17
    sta MMC3_IRQ_LATCH
    lda ppumask_shadow
    and #$E8
    sta PPUMASK
loc_C48B:
    lda #<loc_C3F3
    sta irq_vector
    lda #>loc_C3F3
    sta $AF
    jmp loc_C43E
loc_C496:
    lda $4F
    sta MMC3_IRQ_LATCH
    sec
    lda #$A8
    sbc $4F
    sta $50
    lda #<loc_C4AD
    sta irq_vector
    lda #>loc_C4AD
    sta $AF
    jmp loc_C43E
loc_C4AD:
    lda $50
    sta MMC3_IRQ_LATCH
    jsr sub_C3CF
    lda PPUSTATUS
    lda #$08
    sta PPUADDR
    lda #$80
    sta PPUADDR
loc_C4C2:
    lda $18
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    jmp loc_C48B
loc_C4CF:
    lda #$2F
    sta MMC3_IRQ_LATCH
    jsr sub_C3CF
    lda #$0A
    sta PPUADDR
    lda #$40
    sta PPUADDR
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    jmp loc_C48B
loc_C4EE:
    lda $4E
    sta MMC3_IRQ_LATCH
    sec
    lda #$A8
    sbc $4E
    sta $4F
    lda #<loc_C505
    sta irq_vector
    lda #>loc_C505
    sta $AF
    jmp loc_C43E
loc_C505:
    lda $4F
    sta MMC3_IRQ_LATCH
    lda PPUSTATUS
    lda #$08
    sta PPUADDR
    lda #$00
    sta PPUADDR
    jmp loc_C4C2
loc_C51A:
    lda #$7F
    sta MMC3_IRQ_LATCH
    lda PPUSTATUS
    lda #$09
    sta PPUADDR
    lda #$00
    sta PPUADDR
    jmp loc_C4C2
    .byte $8D,$00,$E0,$A2,$00,$8E,$00,$80,$A9,$70,$8D,$01,$80,$E8,$8E,$00
    .byte $80,$A9,$72,$8D,$01,$80
loc_C545:
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda $4D
    sta PPUADDR
    lda $4E
    sta PPUADDR
    lda ppuctrl_shadow
    and #$FC
    ora #$01
    sta PPUCTRL
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    ldx #$00
    stx MMC3_BANK_SELECT
    lda #$70
    sta MMC3_BANK_DATA
    inx
    stx MMC3_BANK_SELECT
    lda #$72
    sta MMC3_BANK_DATA
    lda mmc3_select_shadow
    sta MMC3_BANK_SELECT
    jmp loc_C43E
loc_C583:
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda #$00
    sta PPUADDR
    lda #$00
    sta PPUADDR
    lda ppuctrl_shadow
    and #$FC
    sta PPUCTRL
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    jmp loc_C43E
loc_C5A7:
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda #$04
    sta PPUADDR
    lda #$00
    sta PPUADDR
    lda ppuctrl_shadow
    and #$FC
    ora #$01
    sta PPUCTRL
    lda #$00
    sta PPUSCROLL
    lda #$00
    sta PPUSCROLL
    ldx #$00
    stx MMC3_BANK_SELECT
    lda #$70
    sta MMC3_BANK_DATA
    inx
    stx MMC3_BANK_SELECT
    lda #$72
    sta MMC3_BANK_DATA
    jmp loc_C43E
    .byte $4C,$C2,$C4

upload_palette:
    ldy #$3F
    sty PPUADDR
    ldx #$00
    stx PPUADDR
loc_C5ED:
    lda $0378,x
    sta PPUDATA
    inx
    cpx #$20
    bne loc_C5ED
    sty PPUADDR
    lda #$00
    sta PPUADDR
    sta PPUADDR
    sta PPUADDR
    rts

sub_C607:
    lda $A2
    bne loc_C647
    lda #$06
    sta MMC3_BANK_SELECT
    lda #$08
    sta MMC3_BANK_DATA
    lda #$07
    sta MMC3_BANK_SELECT
    lda #$09
    sta MMC3_BANK_DATA
    jsr $8000                   ; target in a switchable bank
    ldy #$10
loc_C624:
    ldx sound_queue_len
    beq loc_C632
    lda $03D7,x
    jsr b08_sub_8003
    dec sound_queue_len
    bne loc_C624
loc_C632:
    lda #$06
    sta MMC3_BANK_SELECT
    lda prg_bank_8000
    sta MMC3_BANK_DATA
    lda #$07
    sta MMC3_BANK_SELECT
    lda prg_bank_A000
    sta MMC3_BANK_DATA
    rts
loc_C647:
    inc $A3
    rts

sub_C64A:
    lda $0300
    bpl loc_C652
    jmp sub_C726
loc_C652:
    lda $44
    bne loc_C65D
    jsr sub_C663
    inc $44
    bne loc_C662
loc_C65D:
    jsr sub_C6B5
    dec $44
loc_C662:
    rts

sub_C663:
    lda $0300
    beq loc_C6B4
loc_C668:
    lda $1C
    lsr a
    lda ppuctrl_shadow
    ora #$04
    bcc loc_C673
    and #$FB
loc_C673:
    sta PPUCTRL
    dec $0300
    ldx $3D
    lda PPUSTATUS
    ldy #$1E
    lda $0301,x
    pha
    sta PPUADDR
    lda $0302,x
    sta PPUADDR
    pla
    and #$08
    beq loc_C698
    lda $7F
    bne loc_C698
    ldy #$18
loc_C698:
    lda $1C
    lsr a
    bcc loc_C69F
    ldy #$20
loc_C69F:
    lda $0303,x
    sta PPUDATA
    inx
    dey
    bne loc_C69F
    lda $3D
    eor #$22
    sta $3D
    lda $0300
    bne loc_C668
loc_C6B4:
    rts

sub_C6B5:
    lda $0345
    beq loc_C725
    dec $0345
    ldy #$01
    ldx #$08
    lda $1C
    lsr a
    bcs loc_C6CE
    ldy #$08
    lda $7F
    bne loc_C6CE
    ldx #$06
loc_C6CE:
    sty $00
    stx $01
    ldx $3F
    ldy $3F
    lda $0346,x
    sta $03
    and #$08
    bne loc_C6E3
    lda #$08
    sta $01
loc_C6E3:
    lda $0347,x
    sta $02
loc_C6E8:
    lda $03
    sta PPUADDR
    lda $02
    sta PPUADDR
    lda PPUDATA
    lda PPUDATA
    and $0348,x
    ora $0349,y
    pha
    lda $03
    sta PPUADDR
    lda $02
    sta PPUADDR
    pla
    sta PPUDATA
    lda $02
    clc
    adc $00
    sta $02
    lda $03
    adc #$00
    sta $03
    iny
    dec $01
    bne loc_C6E8
    lda $3F
    eor #$0B
    sta $3F
loc_C725:
    rts

sub_C726:
    lda PPUSTATUS
    ldx #$00
    stx $0300
loc_C72E:
    lda $0301,x
    beq loc_C763
    sta PPUADDR
    inx
    lda $0301,x
    sta PPUADDR
    inx
    lda $0301,x
    and #$7F
    tay
    lda $0301,x
    bpl loc_C74F
    lda ppuctrl_shadow
    ora #$04
    bne loc_C753
loc_C74F:
    lda ppuctrl_shadow
    and #$FB
loc_C753:
    sta PPUCTRL
    inx
loc_C757:
    lda $0301,x
    sta PPUDATA
    inx
    dey
    bne loc_C757
    beq loc_C72E
loc_C763:
    rts

sub_C764:
    lda PPUSTATUS
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
loc_C76E:
    lda $D8,x
    php
    and #$7F
    sta $09
    dex
    lda $D8,x
    sta $08
    dex
    ldy #$02
    plp
    bpl loc_C782
    ldy #$04
loc_C782:
    sty $00
    sty $01
    sty $02
loc_C788:
    lda $09
    sta PPUADDR
    lda $08
    sta PPUADDR
loc_C792:
    lda $D8,x
    sta PPUDATA
    dex
    dec $00
    bne loc_C792
    lda $08
    clc
    adc #$20
    sta $08
    lda $09
    adc #$00
    sta $09
    lda $02
    sta $00
    dec $01
    bne loc_C788
    cpx #$00
    bne loc_C76E
    stx $68
    rts

sub_C7B8:
    ldx #$00
    lda $B6
loc_C7BC:
    lsr a
    bcs loc_C7C5
    inx
    cpx #$08
    bne loc_C7BC
    rts
loc_C7C5:
    txa
    asl a
    tax
    lda dat_C9E9,x
    sta $08
    lda dat_C9EA,x
    sta $09
    lda tbl_C8F7,x
    sta $0A
    lda tbl_C8F7+1,x
    sta $0B
    ldy #$00
    ldx $1C
    lda dat_C9F9,x
    sta $0301
    lda ($08),y
    sta $0302
    iny
    lda ($08),y
    sta $0303
    iny
    ldx #$00
    lda #$C7
    pha
    lda #$FC
    pha
    jmp ($0A)
loc_C7FD:
    jsr sub_C726
    rts
loc_C801:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$08
    bne loc_C801
    ldy stage_step
    lda dat_C3A0,y
    tay
    lda dat_C9FC,y
    sta $0304,x
    inx
    lda #$FE
    jmp loc_C8E8
loc_C81E:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$05
    bne loc_C81E
    lda $B1
    jsr sub_C8C6
    lda #$FD
    jmp loc_C8E8
loc_C833:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$05
    bne loc_C833
    lda $7D
    jsr sub_C8C6
    lda #$FB
    jmp loc_C8E8
loc_C848:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$04
    bne loc_C848
    lda $B2
    jsr sub_C8C6
    lda #$F7
    jmp loc_C8E8
loc_C85D:
    lda $B3
    beq loc_C863
    iny
    iny
loc_C863:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpx #$02
    bne loc_C863
    lda #$EF
    jmp loc_C8E8
loc_C873:
    lda $B4
    beq loc_C879
    iny
    iny
loc_C879:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpx #$02
    bne loc_C879
    lda #$DF
    jmp loc_C8E8
    .byte $4C,$63,$C8
loc_C88C:
    lda ($08),y
    sta $0304,x
    inx
    iny
    lda ($08),y
    sta $0304,x
    inx
    lda lives
    sta $0304,x
    inx
    lda #$BF
    jmp loc_C8E8
loc_C8A4:
    lda ($08),y
    sta $0304,x
    inx
    iny
    cpy #$07
    bne loc_C8A4
    lda $BA
    sta $0304,x
    inx
    lda $B9
    sta $0304,x
    inx
    lda $B8
    sta $0304,x
    inx
    lda #$7F
    jmp loc_C8E8

sub_C8C6:
    sta $01
    asl a
    asl a
    clc
    adc $01
    clc
    adc $08
    sta $0C
    lda $09
    adc #$00
    sta $0D
    lda #$05
    sta $01
loc_C8DC:
    lda ($0C),y
    sta $0304,x
    iny
    inx
    dec $01
    bne loc_C8DC
    rts
loc_C8E8:
    and $B6
    sta $B6
    lda #$00
    sta $0304,x
    lda #$FF
    sta $0300
    rts
tbl_C8F7:
    .word loc_C801
    .word loc_C81E
    .word loc_C833
    .word loc_C848
    .word loc_C85D
    .word loc_C873
    .word loc_C88C
    .word loc_C8A4
    .byte $22,$07,$19,$15,$0A,$17,$0E,$1D,$24,$24,$24,$24,$24,$24,$2A,$08
    .byte $92,$93,$94,$24,$24,$24,$24,$24,$91,$24,$24,$24,$24,$90,$24,$24
    .byte $24,$24,$90,$91,$24,$24,$24,$90,$90,$24,$24,$24,$90,$90,$91,$24
    .byte $24,$90,$90,$90,$24,$24,$90,$90,$90,$91,$24,$90,$90,$90,$90,$24
    .byte $90,$90,$90,$90,$91,$90,$90,$90,$90,$90,$4A,$08,$A2,$A3,$A4,$A7
    .byte $A7,$A7,$A7,$A7,$A1,$A7,$A7,$A7,$A7,$A0,$A7,$A7,$A7,$A7,$A0,$A1
    .byte $A7,$A7,$A7,$A0,$A0,$A7,$A7,$A7,$A0,$A0,$A1,$A7,$A7,$A0,$A0,$A0
    .byte $A7,$A7,$A0,$A0,$A0,$A1,$A7,$A0,$A0,$A0,$A0,$A7,$A0,$A0,$A0,$A0
    .byte $A1,$A0,$A0,$A0,$A0,$A0,$24,$24,$24,$24,$24,$33,$07,$97,$98,$9A
    .byte $9A,$9A,$9A,$9A,$F9,$9A,$9A,$9A,$9A,$99,$9A,$9A,$9A,$9A,$99,$F9
    .byte $9A,$9A,$9A,$99,$99,$9A,$9A,$9A,$99,$99,$F9,$9A,$9A,$99,$99,$99
    .byte $9A,$9A,$99,$99,$99,$F9,$9A,$99,$99,$99,$99,$9A,$99,$99,$99,$99
    .byte $F9,$99,$99,$99,$99,$99,$24,$24,$24,$24,$24,$3A,$02,$24,$24,$95
    .byte $96,$3C,$02,$24,$24,$A5,$A6,$44,$03,$19,$C3,$54,$08,$1D,$12,$16
    .byte $0E,$C3
dat_C9E9:
    .byte $07
dat_C9EA:
    .byte $C9,$15,$C9,$51,$C9,$92,$C9,$D2,$C9,$D8,$C9,$DE,$C9,$E2,$C9
dat_C9F9:
    .byte $2B,$27,$2B
dat_C9FC:
    .byte $9B,$9E,$9D,$9C,$9F,$24

sub_CA02:
    lda $2B
    bne loc_CA15
    lda #$00
    sta $6B
    sta $6C
    sta $6D
    ldx area
    ldy dat_CA23,x
    bne loc_CA16
loc_CA15:
    rts
loc_CA16:
    lda dat_CA3A,y
    sta $08
    lda dat_CA45,y
    sta $09
    jmp ($08)
dat_CA23:
    .byte $00,$00,$07,$00,$00,$01,$02,$03,$00,$00,$00,$00,$00,$05,$08,$04
    .byte $00,$09,$0A,$0B,$00,$00,$00
dat_CA3A:
    .byte $00,$51,$31,$69,$A0,$F2,$17,$1D,$52,$17,$E4
dat_CA45:
    .byte $E4,$CA,$CB,$CB,$CB,$CB,$CC,$CC,$CC,$CC,$CC,$CC
loc_CA51:
    lda $0440
    bpl loc_CA68
    lda $0620
    cmp #$29
    bcs loc_CA68
    lda $0400
    cmp #$0A
    bcs loc_CA68
    jsr sub_D4F5
    rts
loc_CA68:
    lda #$80
    sta $6D
    lda $1A
    bne loc_CA76
    sta $1B
    lda #$EF
    sta $1A
loc_CA76:
    lda #$C0
    sta $38
    sec
    lda $4E
    sbc #$40
    sta $4E
    lda $37
    sbc #$00
    sta $37
    lda $0420
    bpl loc_CA93
    lda $0400
    cmp #$0F
    bne loc_CA96
loc_CA93:
    jmp loc_CB0D
loc_CA96:
    lda $4D
    php
    lda #$4C
    sta $00
    jsr sub_CF6D
    plp
    bmi loc_CAAC
    lda $4D
    bpl loc_CAAC
    lda #$24
    jsr queue_sound
loc_CAAC:
    lda #$00
    sta $5F
    ldx $51
    cpx #$0E
    bcs loc_CB0D
    sec
    lda $52
    sbc #$01
    sta $52
    lda $53
    sbc #$00
    sta $53
    bcs loc_CAD3
    lda dat_CB17,x
    sta $52
    lda dat_CB24,x
    and #$0F
    sta $53
    inc $51
loc_CAD3:
    ldx $51
    cpx #$0E
    bcs loc_CB0D
    lda dat_CB23,x
    and #$F0
    beq loc_CB0D
    bpl loc_CAF3
    clc
    lda $16
    adc #$33
    sta $16
    bcc loc_CB09
    lda #$01
    jsr sub_C0EE
    jmp loc_CB09
loc_CAF3:
    lda #$C0
    sta $6D
    lda #$01
    sta $5F
    sec
    lda $16
    sbc #$33
    sta $16
    bcs loc_CB09
    lda #$01
    jsr sub_C0E5
loc_CB09:
    lda #$80
    sta $6B
loc_CB0D:
    clc
    lda $1A
    eor #$FF
    sbc #$04
    sta $4F
    rts
dat_CB17:
    .byte $18,$B4,$A8,$F0,$18,$78,$D8,$B4,$40,$78,$60,$B4
dat_CB23:
    .byte $60
dat_CB24:
    .byte $81,$00,$82,$00,$41,$00,$84,$00,$41,$00,$84,$00,$84
loc_CB31:
    lda $0420
    bpl loc_CB3D
    lda $0400
    cmp #$0F
    bne loc_CB3E
loc_CB3D:
    rts
loc_CB3E:
    sec
    lda $4E
    sbc #$01
    sta $4E
    lda $4F
    sbc #$00
    sta $4F
    bcs loc_CB61
    lda #$A9
    sta $4E
    lda #$04
    sta $4F
    lda $4D
    cmp #$01
    beq loc_CB5F
    lda #$00
    sta $4D
loc_CB5F:
    inc $4D
loc_CB61:
    lda #$4C
    sta $00
    jsr sub_CF6D
    rts
loc_CB69:
    lda #$03
    ora $4D
    sta $4D
    lda #$90
    sta $38
    lda $18
    sta $37
    lda $0420
    bpl loc_CB83
    lda $0400
    cmp #$0F
    bne loc_CB8D
loc_CB83:
    lda #$C0
    sta $1A
    lda #$00
    sta $1B
    beq loc_CB94
loc_CB8D:
    lda #$33
    sta $00
    jsr sub_CF6D
loc_CB94:
    sec
    lda #$B0
    sbc $1A
    sta $00
    adc #$27
    sta $4E
    rts
loc_CBA0:
    lda $18
    sta $37
    lda $0420
    bpl loc_CBB0
    lda $0400
    cmp #$0F
    bne loc_CBB5
loc_CBB0:
    lda #$D0
    sta $38
    rts
loc_CBB5:
    lda $4D
    and #$01
    beq loc_CBD6
    lda #$80
    sta $65
    lda #$00
    sta $66
    clc
    lda $4E
    adc #$80
    sta $4E
    lda $38
    adc #$00
    sta $38
    cmp #$D0
    bne loc_CBF1
    beq loc_CBEF
loc_CBD6:
    lda #$80
    sta $65
    lda #$FF
    sta $66
    sec
    lda $4E
    sbc #$80
    sta $4E
    lda $38
    sbc #$00
    sta $38
    cmp #$90
    bne loc_CBF1
loc_CBEF:
    inc $4D
loc_CBF1:
    rts
loc_CBF2:
    lda #$01
    sta $5F
    lda $0420
    bpl loc_CC16
    lda $0400
    cmp #$0F
    beq loc_CC16
    lda $1B
    ora $1A
    beq loc_CC16
    sec
    lda $17
    sbc #$66
    sta $17
    bcs loc_CC16
    lda #$01
    jsr sub_C0F7
loc_CC16:
    rts
loc_CC17:
    lda #$80
    sta $00
    bne loc_CC21
loc_CC1D:
    lda #$66
    sta $00
loc_CC21:
    lda #$00
    sta $5F
    lda #$80
    sta $6D
    lda #$80
    sta $6B
    lda #$00
    sta $6C
    lda $0420
    bpl loc_CC51
    lda $0400
    cmp #$0F
    beq loc_CC51
    lda $19
    cmp $42
    beq loc_CC51
    sec
    lda $16
    sbc $00
    sta $16
    bcs loc_CC51
    lda #$01
    jsr sub_C0EE
loc_CC51:
    rts
loc_CC52:
    ldy #$19
loc_CC54:
    lda $07E0,y
    beq loc_CCD0
    tya
    tax
    inc $07E0,x
    inc $07E0,x
    lda $07E0,y
    and #$3F
    bne loc_CCD0
    lda #$80
    sta $01
    lda $07E0,y
    lsr a
    lsr a
    lsr a
    lsr a
    sta $00
    cmp #$08
    bne loc_CC7D
    lda #$00
    sta $01
loc_CC7D:
    lda $07C0,y
    pha
    and #$0F
    ora $01
    sta $07C0,y
    pla
    and #$03
    ora $00
    tax
    lda dat_CCD4,x
    sta $00
    lda #$04
    sta $01
    sec
    lda $0780,y
    pha
    and #$F0
    sbc $18
    sta $02
    pla
    and #$0F
    sbc $19
    bcc loc_CCD0
    lda $02
    cmp #$10
    bcc loc_CCD0
    cmp #$F0
    bcs loc_CCD0
    ldx $68
    cpx #$22
    bcs loc_CCD0
loc_CCB9:
    lda $00
    sta $D9,x
    inx
    inc $00
    dec $01
    bne loc_CCB9
    stx $68
    jsr sub_ED6F
    lda #$00
    sta $00
    jsr sub_EDAD
loc_CCD0:
    dey
    bpl loc_CC54
    rts
dat_CCD4:
    .byte $00,$A2,$82,$92,$00,$D2,$B2,$C2,$00,$B8,$AC,$BC,$00,$D2,$B2,$C2
loc_CCE4:
    ldx $4D
    cpx #$0E
    bcc loc_CCED
    jmp loc_CE82
loc_CCED:
    lda dat_CE24,x
    sta $56
    lda $0420
    bpl loc_CCFE
    lda $0400
    cmp #$0F
    bne loc_CCFF
loc_CCFE:
    rts
loc_CCFF:
    ldx $4D
    ldy dat_CDF3,x
    bmi loc_CD44
    lda dat_CE14,x
    pha
    and #$F0
    sta $08
    pla
    and #$0F
    sta $09
    cpy #$02
    beq loc_CD37
    sec
    lda $0520
    sbc $08
    lda $0540
    bmi loc_CD44
    sbc $09
    php
    cpy #$01
    beq loc_CD2E
    plp
    bcc loc_CD31
    bcs loc_CD44
loc_CD2E:
    plp
    bcc loc_CD44
loc_CD31:
    inc $4D
    inc $4F
    bne loc_CD44
loc_CD37:
    sec
    lda $04C0
    sbc $08
    lda $04E0
    sbc $09
    bcs loc_CD31
loc_CD44:
    ldx $4E
    cpx $4D
    bne loc_CD92
    inc $4E
    lda dat_CE03,x
    bmi loc_CD7B
    sta $00
    asl a
    adc $00
    tay
    lda dat_CE36,y
    pha
    and #$0F
    sta $09
    pla
    and #$F0
    sta $08
    lda dat_CE35,y
    pha
    and #$0F
    sta $0B
    pla
    and #$F0
    sta $0A
    lda dat_CE34,y
    tay
    jsr sub_DE62
    jmp loc_CD92
loc_CD7B:
    cmp #$FF
    beq loc_CD92
    and #$0F
    tay
    lda dat_CE40,y
    ldx #$0F
loc_CD87:
    cmp $0410,x
    bne loc_CD8F
    lsr $0430,x
loc_CD8F:
    dex
    bpl loc_CD87
loc_CD92:
    ldx $4F
    lda dat_CE42,x
    cmp #$FF
    beq loc_CDF2
    lda frame_counter
    and #$03
    bne loc_CDEC
    lda dat_CE42,x
    bpl loc_CDD8
    and #$7F
    tay
    lda $07C0,y
    pha
    ora #$80
    sta $07C0,y
    jsr sub_ED6F
    pla
    tax
    lda #$04
    sta $00
    lda dat_CE7B,x
    ldx $68
loc_CDC0:
    sta $D9,x
    clc
    adc #$01
    inx
    dec $00
    bne loc_CDC0
    stx $68
    lda #$00
    sta $00
    jsr sub_EDAD
    inc $4F
    jmp loc_CDEC
loc_CDD8:
    tay
    lda $07C0,y
    and #$7F
    sta $07C0,y
    jsr sub_ED6F
    jsr sub_ED8A
    inc $4F
    jsr select_game_banks
loc_CDEC:
    jsr sub_C067
    jmp loc_CD92
loc_CDF2:
    rts
dat_CDF3:
    .byte $FF,$00,$02,$01,$01,$02,$02,$FF,$00,$00,$FF,$FF,$02,$01,$FF,$FF
dat_CE03:
    .byte $00,$FF,$01,$80,$02,$81,$FF,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF
dat_CE14:
    .byte $00,$70,$51,$70,$41,$A1,$32,$00,$F0,$B0,$00,$00,$83,$B0,$00,$00
dat_CE24:
    .byte $03,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$00,$00,$01,$01
dat_CE34:
    .byte $B5
dat_CE35:
    .byte $80
dat_CE36:
    .byte $E0,$7B,$80,$40,$91,$81,$80,$DB,$42,$41
dat_CE40:
    .byte $7B,$91
dat_CE42:
    .byte $FF,$07,$06,$05,$04,$FF,$FF,$FF,$FF,$FF,$0C,$0B,$0A,$FF,$8A,$8B
    .byte $8C,$FF,$0E,$10,$13,$16,$11,$14,$17,$FF,$96,$93,$90,$8E,$0D,$0F
    .byte $12,$15,$FF,$95,$92,$8F,$8D,$FF,$FF,$18,$19,$1A,$1B,$FF,$1C,$1D
    .byte $1E,$1F,$FF,$9F,$9E,$9D,$9C,$FF,$FF
dat_CE7B:
    .byte $FF,$F8,$F4,$F0,$EC,$E8,$DC
loc_CE82:
    beq loc_CE85
    rts
loc_CE85:
    ldy #$00
    jsr sub_CF0F
loc_CE8A:
    jsr sub_F606
    ldx #$00
    stx pad1_held
    stx pad1_pressed
    jsr sub_E293
    jsr b12_sub_8239
    jsr sub_F613
    lda $4D
    cmp #$0F
    bne loc_CE8A
    lda #$00
    sta $2A
    jsr b12_sub_8172
    lda #$00
    sta pad1_held
    sta pad1_pressed
    jsr sub_C12C
    lda #$08
    sta ppuctrl_shadow
    lda #$13
    sta area
    lda #$03
    sta stage_in_planet
    lda #$04
    sta planet
    jsr sub_C1E8
    jsr sub_D08C
    lda #$03
    sta $19
    sta $04E0
    lda #$01
    sta $1B
    sta $0540
    lda #$93
    sta $04C0
    lda #$90
    sta $0520
    jsr sub_D172
    jsr select_game_banks
    jsr sub_CFD4
    jsr $819F                   ; target in a switchable bank
    ldx stage_step
    lda $81F4,x
    jsr queue_sound
    lda #$0F
    sta $4D
    lda #$01
    sta $56
    lda #$71
    sta $0410
    lda #$A8
    sta $0430
    ldy #$02
loc_CF08:
    jsr sub_CF0F
    dey
    bne loc_CF08
    rts

; (not executed during recorded play)
sub_CF0F:
    sty $02
    lda #$01
    sta $09
    lda dat_CF40,y
    sta $08
    lda #$03
    sta $0B
    lda dat_CF49,y
    sta $0A
    lda dat_CF64,y
    tay
    jsr sub_DE62
    bcs loc_CF3E
    ldx $00
    ldy $02
    lda dat_CF52,y
    sta $0640,x
    lda dat_CF5B,y
    sta $0106,x
    clc
    rts
loc_CF3E:
    sec
    rts
dat_CF40:
    .byte $8C,$00,$8C,$50,$30,$70,$10,$10,$10
dat_CF49:
    .byte $20,$50,$50,$50,$A0,$50,$A0,$60,$A0
dat_CF52:
    .byte $00,$02,$01,$01,$00,$06,$02,$00,$00
dat_CF5B:
    .byte $1E,$00,$2B,$56,$56,$10,$10,$00,$00
dat_CF64:
    .byte $DD,$DD,$DD,$E9,$E9,$8C,$8C,$EA,$EA

sub_CF6D:
    lda $4D
    bpl loc_CF95
    lda #$00
    sta $66
    lda $00
    sta $65
    sec
    lda $17
    sbc $00
    sta $17
    bcs loc_CF87
    lda #$01
    jsr sub_C0F7
loc_CF87:
    lda $4D
    and #$0F
    tax
    lda $1A
    cmp dat_CFC3,x
    beq loc_CFBC
    bne loc_CFC2
loc_CF95:
    lda #$FF
    sta $66
    lda $00
    eor #$FF
    clc
    adc #$01
    sta $65
    clc
    lda $17
    adc $00
    sta $17
    bcc loc_CFB0
    lda #$01
    jsr sub_C100
loc_CFB0:
    lda $4D
    and #$0F
    tax
    lda $1A
    cmp dat_CFC7,x
    bne loc_CFC2
loc_CFBC:
    lda $4D
    eor #$80
    sta $4D
loc_CFC2:
    rts
dat_CFC3:
    .byte $D0,$D0,$B0,$B0
dat_CFC7:
    .byte $EF,$00,$00,$C0

sub_CFCB:
    jsr sub_D08C
    jsr sub_D172
    jmp select_game_banks

sub_CFD4:
    lda #$60
    sta $0B
    lda #$80
    sta $09
    lda $04C0
    pha
    and #$01
    beq loc_CFF8
    lda $04C0
    and #$F0
    sta $09
    lda $0520
    sta $0B
    lda #$00
    sta $0520
    sta $04C0
loc_CFF8:
    ldx #$00
    clc
    jsr sub_E0AA
    lda $0520
    sta $0521
    lda $0540
    sta $0541
    clc
    lda $04C0
    adc $09
    sta $04C0
    sta $04C1
    lda $19
    adc #$00
    sta $04E0
    sta $04E1
    lda #$80
    sta $0420
    lda #$0F
    sta $0400
    lda #$07
    sta $0460
    pla
    and #$02
    bne loc_D050
    lda #$0F
    sta $0400
    lda #$00
    sta $0420
    lda #$80
    sta $0421
    sta $0441
    lda #$2B
    sta $0401
    lda #$19
    jsr queue_sound
loc_D050:
    lda #$24
    sta $32
    lda #$00
    sta $33
    rts
dat_D059:
    .byte $2B,$27,$2B
dat_D05C:
    .byte $00,$00,$00,$00,$00,$02,$03,$04,$01,$00,$00,$01,$00,$00,$00,$05
    .byte $00,$00,$00,$00,$00,$00,$00,$00
dat_D074:
    .byte $00,$00,$01,$00,$00,$83,$03,$82,$00,$00,$00,$00,$00,$03,$00,$82
    .byte $00,$01,$01,$03,$00,$00,$00,$00

sub_D08C:
    lda #$08
    sta ppuctrl_shadow
    ldx #$9F
    lda #$00
loc_D094:
    sta $00,x
    dex
    bne loc_D094
    lda #$03
    sta $09
    lda #$00
    sta $08
loc_D0A1:
    ldy #$00
    tya
loc_D0A4:
    sta ($08),y
    iny
    bne loc_D0A4
    inc $09
    lda $09
    cmp #$08
    bne loc_D0A1
    ldy #$86
    lda #$00
loc_D0B5:
    sta a:$FF,y
    dey
    bne loc_D0B5
    lda #$01
    sta MMC3_MIRRORING
    lda planet
    sta prg_bank_8000
    ldx area
    lda dat_D05C,x
    sta $39
    lda dat_D217,x
    sta $A7
    lda dat_D074,x
    sta $56
    jsr apply_prg_banks
    ldx stage_in_planet
    lda $9F64,x
    sta $1C
    and #$01
    eor #$01
    sta MMC3_MIRRORING
    lda $9F68,x
    sta $42
    lda $9F50,x
    sta $0100
    lda $9F54,x
    sta $0101
    jsr restore_mmc3_regs
    lda stage_in_planet
    asl a
    asl a
    sta $00
    asl a
    adc $00
    tax
    ldy #$00
loc_D106:
    lda $9F6C,x
    sta $036C,y
    inx
    iny
    cpy #$0C
    bne loc_D106
    ldx #$03
    lda #$00
loc_D116:
    sta $22,x
    sta $26,x
    dex
    bpl loc_D116
    ldx #$1F
    lda #$0F
loc_D121:
    sta $0378,x
    dex
    bpl loc_D121
    jsr upload_palette
    ldx stage_in_planet
    lda $1C
    beq loc_D147
    and #$01
    bne loc_D15D
    lda $9F60,x
    beq loc_D13F
    pha
    lda #$01
    sta $43
    pla
loc_D13F:
    sta $19
    sta $04E0
    jmp loc_D165
loc_D147:
    lda $9F60,x
    pha
    and #$03
    sta $19
    sta $04E0
    pla
    lsr a
    lsr a
    sta $1B
    sta $0540
    jmp loc_D165
loc_D15D:
    lda $9F60,x
    sta $1B
    sta $0540
loc_D165:
    lda $9F58,x
    sta $04C0
    lda $9F5C,x
    sta $0520
    rts

sub_D172:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_C109
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
    ldx $1C
    lda dat_D059,x
    sta PPUADDR
    pha
    lda #$00
    sta PPUADDR
    ldx #$C0
    lda #$24
loc_D195:
    sta PPUDATA
    dex
    bne loc_D195
    pla
    sta PPUADDR
    lda #$F0
    sta PPUADDR
    ldx #$10
    lda #$00
loc_D1A8:
    sta PPUDATA
    dex
    bne loc_D1A8
    lda #$FF
    sta $B6
    lda $04C0
    and #$01
    bne loc_D1F5
loc_D1B9:
    lda $1C
    and #$01
    bne loc_D1D7
    lda $19
    cmp $42
    beq loc_D1D7
    lda $18
    cmp $04C0
    beq loc_D1D7
    lda #$02
    jsr sub_C0EE
    jsr sub_C64A
    jmp loc_D1B9
loc_D1D7:
    lda $1C
    cmp #$02
    beq loc_D1F5
    lda $1B
    cmp $42
    beq loc_D1F5
    lda $1A
    cmp $0520
    beq loc_D1F5
    lda #$02
    jsr sub_C100
    jsr sub_C64A
    jmp loc_D1D7
loc_D1F5:
    lda #$30
    sta $2A
    lda #$F0
    jsr queue_sound
    jsr sub_C252
    cli
    lda #$01
    sta $A6
    jsr sub_C266
loc_D209:
    jsr sub_CA02
    jsr sub_D22F
    jsr wait_frame
    lda $2A
    bpl loc_D209
    rts
dat_D217:
    .byte $00,$00,$05,$00,$01,$01,$01,$01,$02,$02,$02,$02,$03,$03,$03,$03
    .byte $04,$04,$04,$05,$04,$01,$0A,$0A

sub_D22F:
    lda frame_counter
    and #$03
    bne loc_D27A
    lda $2A
    bmi loc_D27A
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    ldy #$00
loc_D242:
    jsr sub_D27B
    cpy #$10
    bcc loc_D242
    lda stage_in_planet
    asl a
    asl a
    asl a
    asl a
    tax
loc_D250:
    lda $9E00,x
    sta $0378,y
    inx
    iny
    cpy #$20
    bcc loc_D250
    dey
loc_D25D:
    sec
    lda $0378,y
    sbc $2A
    bpl loc_D267
    lda #$0F
loc_D267:
    sta $0378,y
    dey
    bpl loc_D25D
    lda $0378
    sta $0388
    sec
    lda $2A
    sbc #$10
    sta $2A
loc_D27A:
    rts

sub_D27B:
    tya
    clc
    adc stage_in_planet
    tax
    lda $9E40,x
    tax
    lda $9E52,x
    tax
    lda $9C00,x
    sta $0378,y
    iny
    lda $9C01,x
    sta $0378,y
    iny
    lda $9C02,x
    sta $0378,y
    iny
    lda $9C03,x
    sta $0378,y
    iny
    rts

sub_D2A5:
    lda frame_counter
    and #$03
    bne loc_D2C5
    lda $2A
    cmp #$04
    bcs loc_D2C5
    ldy #$1F
loc_D2B3:
    sec
    lda $0378,y
    sbc #$10
    bpl loc_D2BD
    lda #$0F
loc_D2BD:
    sta $0378,y
    dey
    bpl loc_D2B3
    inc $2A
loc_D2C5:
    rts

sub_D2C6:
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx #$03
loc_D2CF:
    txa
    pha
    asl a
    asl a
    adc stage_in_planet
    tay
    lda $9E40,y
    tay
    lda $9E50,y
    cmp #$01
    beq loc_D327
    inc $26,x
    lda $26,x
    cmp b06_dat_9E51,y
    bcc loc_D327
    lda #$00
    sta $26,x
    inc $22,x
    lda $22,x
    cmp $9E50,y
    bcc loc_D2FB
    lda #$00
    sta $22,x
loc_D2FB:
    clc
    tya
    adc $22,x
    tay
    lda $9E52,y
    tay
    txa
    asl a
    asl a
    tax
    lda $9C00,y
    sta $0378,x
    iny
    inx
    lda $9C00,y
    sta $0378,x
    iny
    inx
    lda $9C00,y
    sta $0378,x
    iny
    inx
    lda $9C00,y
    sta $0378,x
    iny
loc_D327:
    pla
    tax
    dex
    bpl loc_D2CF
    lda $0378
    sta $0388
    rts

sub_D333:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$01
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b01_sub_9180
loc_D343:
    pla
    sta prg_bank_A000
    pla
    sta prg_bank_8000
    jmp apply_prg_banks

sub_D34C:
    lda dat_D365,y
    sta $0560,x
    lda dat_D3A0,y
    sta $0580,x
    lda dat_D3DB,y
    sta $05A0,x
    lda dat_D416,y
    sta $05C0,x
    rts
dat_D365:
    .byte $00,$00,$11,$00,$4C,$99,$99,$00,$00,$00,$FD,$66,$FD,$00,$66,$80
    .byte $00,$00,$B5,$00,$B5,$00,$00,$90,$CC,$90,$00,$CC,$99,$C0,$80,$00
    .byte $CC,$00,$99,$E6,$B3,$96,$97,$BE,$BE,$97,$96,$B3,$00,$6A,$00,$6A
    .byte $00,$00,$1F,$00,$1F,$00,$4E,$80,$66,$27,$27
dat_D3A0:
    .byte $00,$00,$01,$00,$01,$01,$01,$00,$00,$00,$00,$01,$00,$00,$01,$00
    .byte $00,$00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$01,$02
    .byte $00,$00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$02,$01
    .byte $00,$00,$02,$03,$02,$00,$01,$00,$00,$00,$00
dat_D3DB:
    .byte $00,$99,$44,$39,$00,$66,$99,$CC,$33,$66,$FD,$00,$03,$9A,$9D,$B2
    .byte $34,$00,$B5,$00,$4B,$00,$CC,$90,$00,$70,$34,$00,$22,$AA,$00,$00
    .byte $3A,$44,$00,$00,$0C,$A4,$BC,$67,$DA,$CD,$CD,$34,$00,$6A,$00,$96
    .byte $00,$00,$1F,$00,$E1,$00,$9C,$00,$80,$5E,$A2
dat_D416:
    .byte $00,$00,$04,$05,$00,$FE,$01,$01,$FE,$01,$00,$00,$FF,$FE,$02,$03
    .byte $FF,$01,$00,$00,$FF,$FF,$00,$00,$00,$FF,$FF,$00,$02,$02,$00,$02
    .byte $04,$05,$00,$00,$05,$03,$06,$03,$05,$04,$04,$04,$02,$01,$00,$FE
    .byte $FE,$03,$02,$00,$FD,$FD,$02,$00,$01,$00,$FF

sub_D451:
    lda $0440,x
    bpl loc_D4BE
    ldy $0146,x
    lda $60
    bne loc_D4BE
    lda $0440
    bpl loc_D4BE
    lda $0400
    cmp #$13
    bcc loc_D474
    cmp #$15
    bcs loc_D4BE
    lda $0460
    cmp #$07
    bcc loc_D4BE
loc_D474:
    sec
    lda $0600
    sbc $0600,x
    bcs loc_D481
    eor #$FF
    adc #$01
loc_D481:
    cmp dat_D50F,y
    bcs loc_D4BE
    sec
    lda $0620
    sbc $0620,x
    bcs loc_D493
    eor #$FF
    adc #$01
loc_D493:
    cmp dat_D52A,y
    bcs loc_D4BE
    lda #$00
    sta $0560
    sta $0580
    sta $20
    sta $1F
    lda $B6
    ora #$02
    sta $B6
    ldy $0400,x
    sec
    lda $B1
    sbc #$02
    sta $B1
    beq loc_D4B8
    bcs loc_D4C0
loc_D4B8:
    jsr sub_D4F5
    jmp loc_D4F1
loc_D4BE:
    clc
    rts
loc_D4C0:
    lda $B2
    cmp #$06
    bcc loc_D4D0
    sbc #$02
    sta $B2
    lda $B6
    ora #$08
    sta $B6
loc_D4D0:
    lda #$15
    jsr queue_sound
    lda #$02
    sta $05C0
    lda #$22
    sta $05A0
    lda #$0D
    jsr sub_DAB6
    lda #$5C
    sta $60
    lda $00
    pha
    jsr sub_E41B
    pla
    sta $00
loc_D4F1:
    ldx $4A
    sec
    rts

sub_D4F5:
    lda #$0E
    jsr sub_DAB6
    lda #$80
    sta $2B
    lda #$17
    jsr queue_sound
    lda #$F0
    jsr queue_sound
    lda #$00
    sta $B1
    sta $5B
    rts
dat_D50F:
    .byte $12,$14,$10,$0E,$0B,$11,$14,$18,$10,$10,$18,$18,$10,$0C,$20,$10
    .byte $0E,$12,$0C,$18,$12,$0C,$1A,$0D,$0A,$14,$0E
dat_D52A:
    .byte $18,$1E,$18,$13,$14,$1C,$18,$1C,$1E,$14,$18,$20,$22,$22,$18,$28
    .byte $1A,$1A,$14,$14,$22,$27,$22,$15,$18,$20,$16

sub_D545:
    lda $0440,x
    bpl loc_D594
    txa
    eor frame_counter
    and #$01
    beq loc_D59E
    ldy $0146,x
    lda $0600,x
    sta $01
    lda $0620,x
    sta $02
    ldx #$06
loc_D560:
    lda $0420,x
    bpl loc_D591
    lda $05E0,x
    beq loc_D591
    lda $0440,x
    bpl loc_D591
    sec
    lda $01
    sbc $0600,x
    bcs loc_D57B
    eor #$FF
    adc #$01
loc_D57B:
    cmp dat_D601,y
    bcs loc_D591
    sec
    lda $02
    sbc $0620,x
    bcs loc_D58C
    eor #$FF
    adc #$01
loc_D58C:
    cmp dat_D61C,y
    bcc loc_D5A0
loc_D591:
    dex
    bne loc_D560
loc_D594:
    ldx $4A
    lda $0440,x
    and #$EF
    sta $0440,x
loc_D59E:
    clc
    rts
loc_D5A0:
    lda $05E0,x
    sta $01
    ldy $4A
    lda $0400,y
    cmp #$AC
    bne loc_D5B9
    lda $0400,x
    cmp #$22
    beq loc_D5B9
    cmp #$29
    bne loc_D5C0
loc_D5B9:
    lda $0420,y
    and #$04
    beq loc_D5CB
loc_D5C0:
    cpx #$06
    beq loc_D5C7
    lsr $0420,x
loc_D5C7:
    lda #$00
    sta $01
loc_D5CB:
    stx $02
    ldx $4A
    lda $0440,x
    and #$10
    beq loc_D5DA
    lda #$00
    sta $01
loc_D5DA:
    sec
    lda $05E0,x
    sbc $01
    sta $05E0,x
    lda $01
    beq loc_D5F8
    lda $0440,x
    ora #$10
    sta $0440,x
    lda #$2D
    jsr sub_D637
    ldx $4A
    sec
    rts
loc_D5F8:
    lda #$2E
    jsr sub_D637
    ldx $4A
    clc
    rts
dat_D601:
    .byte $0E,$10,$0C,$0A,$07,$0D,$10,$14,$0C,$0C,$14,$14,$0C,$08,$1C,$0C
    .byte $0A,$0E,$08,$14,$0E,$08,$16,$09,$06,$10,$0A
dat_D61C:
    .byte $0D,$13,$0D,$08,$09,$11,$0D,$11,$13,$09,$0D,$15,$17,$17,$0D,$1D
    .byte $0F,$0F,$09,$09,$17,$1C,$17,$0A,$0D,$15,$0B

sub_D637:
    sta $01
    ldy #$0F
loc_D63B:
    lda $0420,y
    bpl loc_D646
    dey
    cpy #$0C
    bne loc_D63B
    rts
loc_D646:
    ldx $02
    jsr sub_D65F
    lda $05E0,x
    cmp #$01
    bne loc_D655
    lsr $0420,x
loc_D655:
    ldx $01
    txa
    sta $0400,y
    jsr sub_E4FE
    rts

sub_D65F:
    lda $04C0,x
    sta $04C0,y
    lda $04E0,x
    sta $04E0,y
    lda $0520,x
    sta $0520,y
    lda $0540,x
    sta $0540,y
    lda $0420,x
    and #$40
    ora #$80
    sta $0420,y
    sta $0440,y
    rts
    .byte $A5,$60,$F0,$01,$60

sub_D68A:
    lda $B6
    ora #$02
    sta $B6
    dec $B1
    beq loc_D696
    bpl loc_D69D
loc_D696:
    lda #$00
    sta $B1
    jmp sub_D4F5
loc_D69D:
    jmp loc_D4C0
    .byte $A9,$00,$85,$A0,$20,$00,$C0,$4C,$B8,$D6

sub_D6AA:
    lda #$00
    sta prg_bank_8000
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFE0
    ldx #$1F
loc_D6BA:
    lda $0420,x
    bpl loc_D709
    and #$20
    bne loc_D709
loc_D6C3:
    ldy $0400,x
    lda $9000,y
    sta $08
    lda $9100,y
    sta $09
    lda $0460,x
    sta $06
    lda $0440,x
    and #$20
    bne loc_D6FE
    ldy $2B
    bne loc_D6FE
    iny
    inc $0480,x
    lda $0480,x
    cmp ($08),y
    bcc loc_D6FE
    dey
    tya
    sta $0480,x
    inc $0460,x
    lda ($08),y
    cmp $0460,x
    bcs loc_D6FE
    tya
    sta $0460,x
loc_D6FE:
    ldy $06
    iny
    iny
    lda ($08),y
    bne loc_D70B
    sta $0420,x
loc_D709:
    lda #$00
loc_D70B:
    sta $0660,x
    dex
    beq loc_D6C3
    bpl loc_D6BA
    ldx #$02
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    ldx #$1F
loc_D71F:
    ldy $0660,x
    beq loc_D76D
    lda $0400,x
    cmp #$90
    bcs loc_D73C
    lda $9400,y
    sta $0660,x
    lda $9500,y
    sta $0680,x
    lda b09_dat_B600,y
    bcc loc_D760
loc_D73C:
    cmp #$DB
    bcs loc_D751
    lda $9600,y
    sta $0660,x
    lda $9700,y
    sta $0680,x
    lda b09_dat_B700,y
    bcc loc_D760
loc_D751:
    lda $9340,y
    sta $0660,x
    lda $93A0,y
    sta $0680,x
    lda b07_dat_B3A0,y
loc_D760:
    tay
    lda $B400,y
    sta $06A0,x
    lda $B500,y
    sta $06C0,x
loc_D76D:
    dex
    bpl loc_D71F
    ldx #$06
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    lda #$00
    sta $07
    lda frame_counter
    and #$01
    bne loc_D799
    sta $4A
loc_D786:
    jsr sub_D7B8
    lda $07
    and #$01
    bne loc_D7B7
    inc $4A
    lda $4A
    cmp #$20
    bcc loc_D786
    bcs loc_D7AA
loc_D799:
    lda #$1F
    sta $4A
loc_D79D:
    jsr sub_D7B8
    lda $07
    and #$01
    bne loc_D7B7
    dec $4A
    bpl loc_D79D
loc_D7AA:
    ldx $07
    lda #$F8
loc_D7AE:
    sta $0200,x
    inx
    inx
    inx
    inx
    bne loc_D7AE
loc_D7B7:
    rts

sub_D7B8:
    ldx $4A
    lda $0420,x
    bpl loc_D7C8
    and #$20
    bne loc_D7C8
    lda $0440,x
    bmi loc_D7C9
loc_D7C8:
    rts
loc_D7C9:
    tay
    and #$40
    sta $03
    tya
    and #$10
    sta $02
    lda $0620,x
    sta $05
    lda $0600,x
    sta $04
    lda $0660,x
    sta $08
    lda $0680,x
    sta $09
    lda $06A0,x
    sta $0A
    lda $06C0,x
    sta $0B
    ldy #$00
    lda ($08),y
    bmi loc_D7FA
    sta $0102
loc_D7FA:
    iny
    lda ($08),y
    bmi loc_D802
    sta $0103
loc_D802:
    iny
    lda ($08),y
    bmi loc_D80A
    sta $0104
loc_D80A:
    iny
    lda ($08),y
    bmi loc_D812
    sta $0105
loc_D812:
    iny
    lda ($08),y
    sta $06
    iny
    ldx $07
loc_D81A:
    lda ($08),y
    sta $0201,x
    clc
    lda ($0A),y
    iny
    adc $05
    cmp #$C0
    bcs loc_D866
    sta $0200,x
    lda $02
    beq loc_D838
    lda ($08),y
    and #$FC
    ora #$01
    bne loc_D83A
loc_D838:
    lda ($08),y
loc_D83A:
    eor $03
    sta $0202,x
    lda $03
    beq loc_D84D
    lda ($0A),y
    eor #$FF
    clc
    adc #$F9
    jmp loc_D84F
loc_D84D:
    lda ($0A),y
loc_D84F:
    clc
    bmi loc_D858
    adc $04
    bcc loc_D85C
    bcs loc_D866
loc_D858:
    adc $04
    bcc loc_D866
loc_D85C:
    sta $0203,x
    txa
    clc
    adc #$04
    bcs loc_D86E
    tax
loc_D866:
    iny
    dec $06
    bne loc_D81A
    stx $07
    rts
loc_D86E:
    rol $07
    rts

sub_D871:
    lda $0400
    cmp #$15
    bcc loc_D881
loc_D878:
    lda #$00
    sta $00
    sta $34
    sta $35
    rts
loc_D881:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    inc $69
    ldx #$00
    lda #$06
    sta $04
    jsr sub_D8DE
    jsr sub_D904
    sta $35
    jsr sub_D8F1
    jsr sub_D904
    sta $34
    jsr select_game_banks
    lda $05C0
    bmi loc_D8BE
    lda $0400
    cmp #$0A
    beq loc_D8C7
    ldy $34
    lda dat_D95C,y
    bne loc_D8BB
    ldy $35
    lda dat_D95C,y
loc_D8BB:
    sta $00
    rts
loc_D8BE:
    lda $34
    bne loc_D8C4
    lda $35
loc_D8C4:
    sta $00
    rts
loc_D8C7:
    ldy $34
    lda $8977,y
    and #$02
    bne loc_D8DB
    ldy $35
    lda $8977,y
    and #$02
    bne loc_D8DB
    ldy #$00
loc_D8DB:
    sty $00
    rts

sub_D8DE:
    clc
    lda $04C0,x
    adc $04
    sta $08
    lda $04E0,x
    adc #$00
    sta $09
    jsr sub_DC09
    rts

sub_D8F1:
    sec
    lda $04C0,x
    sbc $04
    sta $08
    lda $04E0,x
    sbc #$00
    sta $09
    jsr sub_DC09
    rts

sub_D904:
    lda $05C0,x
    bpl loc_D913
    lda $00
    cmp #$0E
    beq loc_D913
    cmp #$05
    bne loc_D916
loc_D913:
    lda $00
    rts
loc_D916:
    lda $00
    pha
    lda $0B
    pha
    lda $0A
    pha
    and #$07
    sta $00
    clc
    lda $05C0,x
    eor #$FF
    adc #$01
    cmp $00
    bcs loc_D93C
    stx $00
    tsx
    lda $0103,x
    ldx $00
    sta $00
    jmp loc_D94E
loc_D93C:
    clc
    lda $0A
    sbc $00
    sta $0A
    bcs loc_D94B
    sbc #$0F
    sta $0A
    dec $0B
loc_D94B:
    jsr sub_DC09
loc_D94E:
    pla
    sta $0A
    pla
    sta $0B
    pla
    cmp $00
    bne loc_D95B
    lda #$00
loc_D95B:
    rts
dat_D95C:
    .byte $00,$00,$02,$00,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00

sub_D96C:
    lda $0400
    cmp #$16
    bcc loc_D976
    jmp loc_D878
loc_D976:
    lda #$00
    sta $69
    jsr sub_DAC7
    ldy $35
    lda dat_D9FC,y
    beq loc_D9E6
    bpl loc_D9F9
    jsr sub_DA0C
    bcc loc_D9E6
    lda $0400
    cmp #$10
    bcc loc_D9C9
    lda pad1_held
    and #$C0
    beq loc_D99E
    lda pad1_held
    and #$01
    bne loc_D9A3
loc_D99E:
    lda dat_D9FC,y
    bne loc_D9F7
loc_D9A3:
    lda $0540
    bmi loc_D99E
    lda $0400
    cmp #$11
    bcc loc_D9B2
    jsr b12_sub_8987
loc_D9B2:
    lda #$0A
    jsr sub_DAB6
    ldx #$00
    stx $05A0
    stx $05C0
    stx $59
    lda dat_D9FC,y
    and #$0F
    jmp loc_D9F9
loc_D9C9:
    ldy $34
    lda dat_D9FC,y
    bpl loc_D9F9
    jsr sub_DA0C
    bcc loc_D9F5
    lda pad1_held
    and #$C0
    beq loc_D9E1
    lda pad1_held
    and #$10
    bne loc_D9A3
loc_D9E1:
    lda dat_D9FC,y
    bne loc_D9F7
loc_D9E6:
    ldy $34
    lda dat_D9FC,y
    bpl loc_D9F9
    jsr sub_DA0C
    lda dat_D9FC,y
    bcs loc_D9F7
loc_D9F5:
    lda #$00
loc_D9F7:
    and #$0F
loc_D9F9:
    sta $00
    rts
dat_D9FC:
    .byte $00,$00,$82,$00,$84,$05,$00,$02,$88,$89,$0A,$0B,$00,$00,$00,$8F

sub_DA0C:
    lda #$40
    sta $01
    ldx #$00
    lda $0400
    cmp #$11
    bcc sub_DA2B
    cmp #$15
    bcs sub_DA2B
    lda pad1_held
    and #$C0
    bne loc_DA2E
    lda $0420
    eor #$40
    jmp loc_DA2E

sub_DA2B:
    lda $0420,x
loc_DA2E:
    and #$40
    beq loc_DA79
    lda dat_D9FC,y
    cmp #$89
    beq loc_DAB4
    pha
    clc
    lda $04A0,x
    adc $0560,x
    lda $08
    adc $0580,x
    sta $02
    eor $08
    sta $00
    pla
    cmp #$8F
    beq loc_DA65
    lda $00
    and #$08
    bne loc_DAB2
    lda $01
    beq loc_DAB4
    lda $02
    and #$07
    eor #$07
    beq loc_DAB2
    bne loc_DAB4
loc_DA65:
    lda $00
    and #$10
    bne loc_DAB2
    lda $01
    beq loc_DAB4
    lda $02
    and #$0F
    eor #$0F
    beq loc_DAB2
    bne loc_DAB4
loc_DA79:
    lda dat_D9FC,y
    cmp #$88
    beq loc_DAB4
    pha
    sec
    lda $04A0,x
    sbc $0560,x
    lda $08
    sbc $0580,x
    sta $00
    pla
    cmp #$8F
    beq loc_DAA4
    lda $00
    and #$07
    beq loc_DAB2
    lda $00
    eor $08
    and #$08
    beq loc_DAB4
    bne loc_DAB2
loc_DAA4:
    lda $00
    and #$0F
    beq loc_DAB2
    lda $00
    eor $08
    and #$10
    beq loc_DAB4
loc_DAB2:
    sec
    rts
loc_DAB4:
    clc
    rts

sub_DAB6:
    cmp $0400
    beq loc_DAC6
    sta $0400
    lda #$00
    sta $0460
    sta $0480
loc_DAC6:
    rts

sub_DAC7:
    lda #$0F
    sta $04
    ldx #$00

sub_DACD:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    clc
    lda $0520,x
    adc $04
    bcs loc_DAE0
    cmp #$F0
    bcc loc_DAE3
loc_DAE0:
    adc #$0F
    sec
loc_DAE3:
    sta $0A
    lda $0540,x
    adc #$00
    bpl loc_DAF0
    lda #$00
    sta $0A
loc_DAF0:
    sta $0B
    jsr sub_DC09
    lda $00
    sta $34
    sec
    lda $0520,x
    sbc $04
    bcs loc_DB04
    sbc #$0F
    clc
loc_DB04:
    sta $0A
    lda $0540,x
    sbc #$00
    bpl loc_DB11
    lda #$00
    sta $0A
loc_DB11:
    sta $0B
    jsr sub_DC09
    lda $00
    sta $35
    jmp select_game_banks

sub_DB1D:
    lda $0400
    cmp #$15
    bcc loc_DB2A
    lda #$00
    sta $00
    beq loc_DB2A
loc_DB2A:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx #$00
    lda #$06
    sta $04
    lda $0420
    and #$40
    beq loc_DB44
    jsr sub_D8F1
    jmp loc_DB47
loc_DB44:
    jsr sub_D8DE
loc_DB47:
    lda $00
    beq loc_DB50
    jsr sub_D904
    sta $00
loc_DB50:
    jmp select_game_banks

sub_DB53:
    lda $06
    beq loc_DB72
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    lda $04C0,x
    sta $08
    lda $04E0,x
    sta $09
    lda #$00
    sta $35
    jsr sub_DC09
    jmp loc_DB8A
loc_DB72:
    lda $2F
    sta $04
    dec $04
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_D8DE
    jsr sub_D904
    sta $35
    jsr sub_D8F1
loc_DB8A:
    jsr sub_D904
    sta $34
    jsr select_game_banks
    ldx $4A
    lda $05C0,x
    bmi loc_DBA8
    ldy $34
    lda dat_D95C,y
    bne loc_DBA5
    ldy $35
    lda dat_D95C,y
loc_DBA5:
    sta $06
    rts
loc_DBA8:
    lda $34
    bne loc_DBAE
    lda $35
loc_DBAE:
    sta $06
    rts

sub_DBB1:
    lda $05
    beq loc_DBCE
    sec
    lda $30
    sbc #$04
    bcs loc_DBBE
    lda #$00
loc_DBBE:
    sta $0A
    jsr b12_sub_8DAC
    jsr sub_DBFC
    lda $00
    sta $34
    ldx $4A
    bne loc_DBE2
loc_DBCE:
    lda $30
    sta $04
    dec $04
    jsr sub_DACD
    ldx $4A
    ldy $35
    lda dat_D9FC,y
    beq loc_DBE2
    bpl loc_DBF9
loc_DBE2:
    ldy $34
    lda dat_D9FC,y
    bpl loc_DBF7
    lda #$40
    sta $01
    jsr sub_DA2B
    lda dat_D9FC,y
    bcs loc_DBF7
    lda #$00
loc_DBF7:
    and #$0F
loc_DBF9:
    sta $05
    rts

sub_DBFC:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_DC09
    jmp select_game_banks

sub_DC09:
    ldy #$01
    lda $1C
    beq loc_DC16
    dey
    cmp #$01
    bne loc_DC16
    ldy $42
loc_DC16:
    cpy $0B
    bcs loc_DC20
    sty $0B
    lda #$EF
    sta $0A
loc_DC20:
    jsr sub_DDA0
    lda $8400,y
    lsr a
    lsr a
    lsr a
    lsr a
    sta $00
    cmp #$06
    bcc loc_DC4D
    cmp #$0E
    bcs loc_DC4D
    sbc #$05
    asl a
    asl a
    tay
    lda $08
    and #$08
    beq loc_DC40
    iny
loc_DC40:
    lda $0A
    and #$08
    beq loc_DC48
    iny
    iny
loc_DC48:
    lda dat_DCFB,y
    sta $00
loc_DC4D:
    lda $00
    bne loc_DC6B

sub_DC51:
    lda $08
    and #$F0
    sta $01
    lda $0A
    and #$F0
    sta $02
    lda $1C
    beq loc_DC6C
    cmp #$01
    beq loc_DC68
    jmp loc_DCC9
loc_DC68:
    jmp loc_DC9F
loc_DC6B:
    rts
loc_DC6C:
    ldy $4C
loc_DC6E:
    cpy #$20
    beq loc_DC9E
    lda $0780,y
    and #$0F
    cmp $09
    beq loc_DC80
loc_DC7B:
    bcs loc_DC9E
    iny
    bne loc_DC6E
loc_DC80:
    lda $0780,y
    and #$F0
    cmp $01
    bne loc_DC7B
    lda $07A0,y
    and #$0F
    cmp $0B
    bne loc_DC7B
    lda $07A0,y
    and #$F0
    cmp $02
    bne loc_DC7B
    jmp loc_DD1B
loc_DC9E:
    rts
loc_DC9F:
    ldy $4C
loc_DCA1:
    cpy #$20
    beq loc_DCC8
    lda $07A0,y
    and #$0F
    cmp $0B
    beq loc_DCB3
loc_DCAE:
    bcs loc_DCC8
    iny
    bne loc_DCA1
loc_DCB3:
    lda $07A0,y
    and #$F0
    cmp $02
    bne loc_DCAE
    lda $0780,y
    and #$F0
    cmp $01
    bne loc_DCAE
    jmp loc_DD1B
loc_DCC8:
    rts
loc_DCC9:
    ldy $4C
loc_DCCB:
    cpy #$20
    beq loc_DCF2
    lda $0780,y
    and #$0F
    cmp $09
    beq loc_DCDD
loc_DCD8:
    bcs loc_DCF2
    iny
    bne loc_DCCB
loc_DCDD:
    lda $0780,y
    and #$F0
    cmp $01
    bne loc_DCD8
    lda $07A0,y
    and #$F0
    cmp $02
    bne loc_DCD8
    jmp loc_DD1B
loc_DCF2:
    rts
dat_DCF3:
    .byte $01,$02,$04,$08,$10,$20,$40,$80
dat_DCFB:
    .byte $00,$00,$01,$01,$00,$00,$07,$07,$08,$00,$08,$00,$00,$09,$00,$09
    .byte $08,$00,$08,$03,$00,$09,$03,$09,$00,$00,$08,$00,$00,$00,$00,$09
loc_DD1B:
    lda $07C0,y
    bpl loc_DD37
    sty $00
    ldy planet
    lda dat_DD92,y
    tay
    lda tbl_DD98,y
    sta $0C
    lda tbl_DD9C,y
    sta $0D
    ldy $00
    jmp ($0C)
loc_DD37:
    rts
loc_DD38:
    lda #$03
    sta $00
    rts
loc_DD3D:
    lda $07C0,y
    and #$01
    beq loc_DD49
    lda #$0F
    sta $00
    rts
loc_DD49:
    lda #$03
    sta $00
    rts
loc_DD4E:
    lda $07C0,y
    beq loc_DD5E
    and #$07
    cmp #$04
    bcc loc_DD63
    lda #$0F
    sta $00
    rts
loc_DD5E:
    lda #$03
    sta $00
    rts
loc_DD63:
    txa
    bne loc_DD5E
    lda $69
    beq loc_DD5E
    lda $05C0
    bpl loc_DD5E
    lda $07E0,y
    bne loc_DD5E
    lda #$02
    sta $07E0,y
    bne loc_DD5E
loc_DD7B:
    lda stage_in_planet
    cmp #$03
    bne loc_DD8D
    lda $07C0,y
    and #$0F
    beq loc_DD8D
    lda #$02
    sta $00
    rts
loc_DD8D:
    lda #$03
    sta $00
    rts
dat_DD92:
    .byte $00,$01,$00,$02,$03,$00
tbl_DD98:
    .byte <loc_DD38,<loc_DD3D,<loc_DD4E,<loc_DD7B
tbl_DD9C:
    .byte >loc_DD38,>loc_DD3D,>loc_DD4E,>loc_DD7B

sub_DDA0:
    lda $09
    sta $00
    lda $1C
    and #$01
    php
    lda $0B
    plp
    bne loc_DDB2
    asl a
    asl a
    ora $00
loc_DDB2:
    sta $00
    tay
    lda $036C,y
    sta $00
    lda $0A
    and #$E0
    sta $01
    lda $08
    lsr a
    lsr a
    lsr a
    ora $01
    lsr a
    lsr a
    sta $0C
    lsr a
    lsr a
    lsr a
    sta $0D
    lda $00
    sta $01
    lda #$00
    lsr $01
    ror a
    lsr $01
    ror a
    sta $0E
    ldy $01
    sty $0F
    lsr $01
    ror a
    lsr $01
    ror a
    lsr $01
    ror a
    clc
    adc $0E
    sta $0E
    lda $0F
    adc $01
    sta $0F
    clc
    lda $0F
    adc #$8D
    sta $0F
    lda $0C
    pha
    tay
    lda ($0E),y
    sta $0C
    clc
    lda #$40
    adc $0D
    tay
    lda ($0E),y
    sta $01
    pla
    and #$07
    eor #$07
    tay
    lda dat_DCF3,y
    and $01
    php
    lda #$00
    plp
    beq loc_DE22
    lda #$01
loc_DE22:
    asl $0C
    rol a
    asl $0C
    rol a
    sta $0D
    clc
    lda $0D
    adc #$85
    sta $0D
    ldy #$00
    lda $08
    and #$10
    beq loc_DE3A
    iny
loc_DE3A:
    lda $0A
    and #$10
    beq loc_DE42
    iny
    iny
loc_DE42:
    lda ($0C),y
    tay
    rts

sub_DE46:
    lda planet
    sta prg_bank_8000
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jmp b09_loc_BFFD

sub_DE54:
    lda planet
    sta prg_bank_8000
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jmp b09_loc_BFFA

sub_DE62:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFF7
    pla
    sta prg_bank_A000
    pla
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx $4A
    rts
    .byte $A9,$09,$85,$A1,$20,$00,$C0,$20,$F4,$BF,$20,$7A,$C0,$A6,$4A,$60

sub_DE8E:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFF1
    pla
    sta prg_bank_A000
    pla
    sta prg_bank_8000
    jsr apply_prg_banks
    ldx $4A
    rts

sub_DEAA:
    lda #$09
    sta prg_bank_A000
    jsr apply_prg_banks
    jsr b09_sub_BFEE
    jsr select_game_banks
    ldx $4A
    rts

sub_DEBA:
    jsr sub_DFEE
    jsr sub_E02F
    rts

sub_DEC1:
    jsr sub_DFEE
    lda $05A0,x
    pha
    lda $05C0,x
    pha
    clc
    lda $05A0,x
    adc $65
    sta $05A0,x
    lda $05C0,x
    adc $66
    sta $05C0,x
    jsr sub_E02F
    pla
    sta $05C0,x
    pla
    sta $05A0,x
    jmp loc_E088

sub_DEEB:
    jsr sub_DEC1
    jmp sub_DEF7

sub_DEF1:
    jsr sub_DFEE
    jsr sub_E02F

sub_DEF7:
    lda #$00
    sta $00
    lda $0420,x
    and #$01
    beq loc_DF0B
    jsr sub_D451
    bcc loc_DF0B
    lda #$01
    sta $00
loc_DF0B:
    lda $0420,x
    and #$02
    beq loc_DF1D
    jsr sub_D545
    bcc loc_DF1D
    lda #$02
    ora $00
    sta $00
loc_DF1D:
    rts

sub_DF1E:
    jsr sub_DF32
    jmp sub_DEF7

sub_DF24:
    jsr sub_DF2A
    jmp sub_DEF7

sub_DF2A:
    lda #$01
    sta $05
    sta $06
    bne loc_DF38

sub_DF32:
    lda #$00
    sta $05
    sta $06
loc_DF38:
    jsr sub_DFEE
    lda $0420,x
    and #$40
    beq loc_DF70
    sec
    lda $04C0,x
    sbc $2F
    sta $08
    lda $04E0,x
    sbc #$00
    sta $09
    jsr sub_DBB1
    lda $05
    beq loc_DF9D
    lda $08
    and #$07
    eor #$07
    sec
    adc $04C0,x
    sta $04C0,x
    lda $04E0,x
    adc #$00
    sta $04E0,x
    jmp loc_DF9D
loc_DF70:
    clc
    lda $04C0,x
    adc $2F
    sta $08
    lda $04E0,x
    adc #$00
    sta $09
    jsr sub_DBB1
    lda $05
    beq loc_DF9D
    lda $08
    and #$07
    sta $00
    sec
    lda $04C0,x
    sbc $00
    sta $04C0,x
    lda $04E0,x
    sbc #$00
    sta $04E0,x
loc_DF9D:
    jsr sub_E02F
    lda $05C0,x
    bpl loc_DFCD
    lda $30
    jsr b12_sub_8DAC
    jsr sub_DB53
    lda $06
    beq loc_DFED
    lda $0A
    and #$07
    sec
    sta $0B
    jsr sub_E0CD
    lda $0420,x
    and #$10
    beq loc_DFED
    lda #$FF
    sta $05A0,x
    sta $05C0,x
    jmp loc_DFED
loc_DFCD:
    lda $30
    jsr b12_sub_8D8D
    jsr sub_DB53
    lda $06
    beq loc_DFED
    lda #$00
    sta $05C0,x
    sta $05A0,x
    lda $0A
    and #$07
    eor #$07
    sec
    sta $0B
    jsr sub_E0AA
loc_DFED:
    rts

sub_DFEE:
    lda $0420,x
    and #$40
    beq $E013

sub_DFF5:
    sec
    lda $04A0,x
    sbc $0560,x
    sta $04A0,x
    .byte $BD   ; lda $04C0,x  (continues in bank 15)
