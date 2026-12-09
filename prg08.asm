; ========================================================================
; PRG bank 8 (8 KB)  file offset $10010  runs at $8000-$9FFF
; ========================================================================
.segment "PRG08"


b08_sub_8000:
    jmp b08_loc_803A

b08_sub_8003:
    jmp b08_loc_80C9

b08_sub_8006:
    lda #$00
    sta $C2
    ldy #$08
b08_loc_800C:
    asl $C2
    rol $C1
    bcc b08_loc_801F
    clc
    lda $C2
    adc $C4
    sta $C2
    lda $C1
    adc #$00
    sta $C1
b08_loc_801F:
    dey
    bne b08_loc_800C
    rts

; Jump engine (bank 8): call with A = index; the .word table follows the JSR.
b08_jump_engine:
    asl a
    tay
    iny
    pla
    sta $C1
    pla
    sta $C2
    lda ($C1),y
    pha
    iny
    lda ($C1),y
    sta $C2
    pla
    sta $C1
    jmp ($C1)
b08_loc_803A:
    lda $C0
    lsr a
    bcs b08_loc_80A2
    lda $D0
    ora $D1
    beq b08_loc_8048
    jsr b08_sub_820C
b08_loc_8048:
    clc
    lda $CA
    adc $C8
    sta $C8
    lda $C9
    adc #$00
    sta $C7
    lda $CF
    pha
    ldx #$03
b08_loc_805A:
    lda $CF
    lsr a
    bcc b08_loc_8062
    jsr b08_sub_8298
b08_loc_8062:
    lda $C0
    and #$02
    bne b08_loc_806F
    txa
    pha
    jsr b08_sub_834B
    pla
    tax
b08_loc_806F:
    lsr $CF
    dex
    bpl b08_loc_805A
    pla
    sta $CF
    lsr $C0
    asl $C0
    lda $CC
    and #$7F
    beq b08_loc_80A2
    ldy #$00
    sty $C1
    ldy #$04
b08_loc_8087:
    asl a
    rol $C1
    dey
    bne b08_loc_8087
    clc
    adc $C0
    sta $C0
    lda $C1
    adc $CD
    bcc b08_loc_80A0
    lda $CC
    and #$80
    sta $CC
    lda #$FF
b08_loc_80A0:
    sta $CD
b08_loc_80A2:
    rts

b08_sub_80A3:
    txa
    and #$03
    eor #$03
    asl a
    asl a
    tay
    lda #$30
    cpy #$08
    bne b08_loc_80B3
    lda #$00
b08_loc_80B3:
    sta SQ1_VOL,y
    rts

b08_sub_80B7:
    pha
    txa
    and #$03
    eor #$03
    asl a
    asl a
    sty $C4
    ora $C4
    tay
    pla
    sta SQ1_VOL,y
    rts
b08_loc_80C9:
    inc $C0
    jsr b08_sub_80D1
    dec $C0
    rts

b08_sub_80D1:
    cmp #$F0
    bcc b08_loc_80D8
    jmp b08_loc_8165
b08_loc_80D8:
    cmp b08_dat_8A00
    bcc b08_sub_80E3
    sec
    sbc b08_dat_8A00
    bcs b08_loc_80D8

b08_sub_80E3:
    asl a
    tax
    lda b08_dat_8A04,x
    sta $C1
    lda b08_dat_8A03,x
    sta $C2
    ora $C1
    beq b08_loc_8139
    ldy #$00
    lda ($C1),y
    beq b08_loc_813A
    inx
    sta $C4
    and #$7F
    cmp $CE
    bcc b08_loc_8139
    sta $CE
    bne b08_loc_8110
    lda $D6
    bpl b08_loc_8110
    lda $C4
    bmi b08_loc_8110
    sty $D7
b08_loc_8110:
    sty $D6
    asl $C4
    ror $D6
    bpl b08_loc_811A
    stx $D7
b08_loc_811A:
    inc $C1
    lda $C1
    sta $D0
    bne b08_loc_8124
    inc $C2
b08_loc_8124:
    lda $C2
    sta $D1
    tya
    sta $D2
    sta $D3
    sta $D4
    sta $D5
    ldy #$27
b08_loc_8133:
    sta $0700,y
    dey
    bpl b08_loc_8133
b08_loc_8139:
    rts
b08_loc_813A:
    ldx #$01
    stx $C9
    ldx #$99
    stx $CA
    sta $C8
    sta $CB
    sta $CC
    sta $CD
    ldx #$53
b08_loc_814C:
    sta $0728,x
    dex
    bpl b08_loc_814C
    ldx #$03
b08_loc_8154:
    iny
    lda ($C1),y
    sta $0754,x
    iny
    lda ($C1),y
    sta $0750,x
    dex
    bpl b08_loc_8154
    bmi b08_sub_81A8
b08_loc_8165:
    sty $C3
    and #$07
    jsr b08_jump_engine
b08_tbl_816C:
    .word b08_loc_817C
    .word b08_loc_817F
    .word b08_sub_819B
    .word b08_loc_81D8
    .word b08_loc_81E0
    .word b08_loc_81E7
    .word b08_loc_81EE
    .word b08_loc_8204
b08_loc_817C:
    jsr b08_sub_819B
b08_loc_817F:
    lda #$00
    sta $CE
    sta $D0
    sta $D1
    sta $D7
    sta $D8

b08_sub_818B:
    lda $CF
    beq b08_loc_819A
    eor #$0F
    sta $CF
    jsr b08_sub_81A8
    lda #$00
    sta $CF
b08_loc_819A:
    rts

b08_sub_819B:
    lda #$00
    ldx #$03
b08_loc_819F:
    sta $0754,x
    sta $0750,x
    dex
    bpl b08_loc_819F

b08_sub_81A8:
    lda $CF
    pha
    ldx #$03
b08_loc_81AD:
    lda $CF
    lsr a
    bcs b08_loc_81C2
    jsr b08_sub_80A3
    lda $0754,x
    ora $0750,x
    beq b08_loc_81C2
    lda #$FF
    sta $077C,x
b08_loc_81C2:
    lsr $CF
    dex
    bpl b08_loc_81AD
    pla
    sta $CF
    lda #$08
    sta SQ1_SWEEP
    sta SQ2_SWEEP
    lda #$0F
    sta SND_CHN
    rts
b08_loc_81D8:
    lda $C0
    ora #$02
    sta $C0
    bne b08_sub_81A8
b08_loc_81E0:
    lda $C0
    and #$FD
    sta $C0
    rts
b08_loc_81E7:
    asl $C3
    beq b08_loc_81EE
    sec
    ror $C3
b08_loc_81EE:
    lda $C0
    and #$0F
    sta $C0
    ldy $C3
    sty $CC
    beq b08_loc_8201
    ldy #$FF
    cpy $CD
    bne b08_loc_8203
    iny
b08_loc_8201:
    sty $CD
b08_loc_8203:
    rts
b08_loc_8204:
    lda #$00
    sec
    sbc $C3
    sta $D8
    rts

b08_sub_820C:
    lda $D3
    beq b08_loc_8215
    dec $D3
    dec $D5
    rts
b08_loc_8215:
    jsr b08_sub_8340
    sta $C4
    asl a
    bcc b08_loc_822D
    sty $CE
    lda $D7
    lsr a
    bcc b08_loc_822A
    jsr b08_sub_80E3
    jmp b08_loc_8215
b08_loc_822A:
    jmp b08_loc_817F
b08_loc_822D:
    lsr $C4
    bcc b08_loc_8260
    jsr b08_sub_8340
    asl a
    beq b08_loc_8243
    asl $D6
    php
    cmp $D6
    beq b08_loc_8250
    plp
    ror $D6
    inc $D6
b08_loc_8243:
    jsr b08_sub_8340
    tax
    jsr b08_sub_8340
    sta $D0
    stx $D1
    bne b08_loc_8215
b08_loc_8250:
    tya
    plp
    ror a
    sta $D6
    clc
    lda #$02
    adc $D0
    sta $D0
    bcc b08_loc_8260
    inc $D1
b08_loc_8260:
    lsr $C4
    bcc b08_loc_8269
    jsr b08_sub_8340
    sta $D4
b08_loc_8269:
    lsr $C4
    bcc b08_loc_8272
    jsr b08_sub_8340
    sta $D2
b08_loc_8272:
    jsr b08_sub_8340
    sta $D3
    sta $C1
    lda $D4
    sta $C4
    jsr b08_sub_8006
    ldy $C1
    iny
    sty $D5
    inc $C0
    jsr b08_sub_8340
    pha
    eor $CF
    beq b08_loc_8294
    sta $CF
    jsr b08_sub_818B
b08_loc_8294:
    pla
    sta $CF
    rts

b08_sub_8298:
    ldy $0700,x
    beq b08_loc_82A0
    jsr b08_sub_8664
b08_loc_82A0:
    lda $C0
    lsr a
    bcs b08_loc_82C4
    jsr b08_sub_869A
    lda $D3
    beq b08_loc_82B4
    cpx #$01
    beq b08_loc_82B5
    lda $D5
    beq b08_loc_82BA
b08_loc_82B4:
    rts
b08_loc_82B5:
    dec $0710,x
    bne b08_loc_82B4
b08_loc_82BA:
    lda $0704,x
    and #$04
    bne b08_loc_82B4
    jmp b08_sub_8583
b08_loc_82C4:
    lda #$00
    sta $C4
    jsr b08_sub_8340
b08_loc_82CB:
    lsr a
    bcc b08_loc_82DA
    pha
    jsr b08_sub_8340
    sta $C3
    lda $C4
    jsr b08_sub_82E0
    pla
b08_loc_82DA:
    beq b08_loc_82ED
    inc $C4
    bne b08_loc_82CB

b08_sub_82E0:
    jsr b08_jump_engine
b08_tbl_82E3:
    .word b08_loc_864F
    .word b08_loc_868D
    .word b08_loc_863A
    .word b08_loc_8687
    .word b08_loc_8681
b08_loc_82ED:
    jsr b08_sub_8340
    tay
    bne b08_loc_8303
    sta $0710,x
    lda $0704,x
    and #$F8
    ora #$04
    sta $0704,x
    jmp b08_sub_80A3
b08_loc_8303:
    lda $0704,x
    ora #$20
    sta $0704,x
    lda $0718,x
    asl a
    lda #$54
    bcs b08_loc_8315
    lda #$0A
b08_loc_8315:
    sta $071C,x
    tya
    bpl b08_loc_8325
    cpx #$01
    bne b08_loc_8322
    jsr b08_sub_858E
b08_loc_8322:
    jmp b08_sub_8624
b08_loc_8325:
    jsr b08_sub_858E
    lda #$FF
    sta $077C,x
    dey
    txa
    bne b08_loc_8339
    sta $C3
    tya
    eor #$0F
    jmp b08_sub_8616
b08_loc_8339:
    tya
    clc
    adc $D2
    jmp b08_sub_85BE

b08_sub_8340:
    ldy #$00
    lda ($D0),y
    inc $D0
    bne b08_loc_834A
    inc $D1
b08_loc_834A:
    rts

b08_sub_834B:
    txa
    ora #$28
    tax
    lda $0728,x
    ora $072C,x
    beq b08_loc_8384
    lda $0738,x
    beq b08_loc_8385
    ldy $0700,x
    beq b08_loc_8367
    jsr b08_sub_8664
    jsr b08_sub_869A
b08_loc_8367:
    lda $0740,x
    sec
    sbc $C7
    sta $0740,x
    beq b08_loc_8374
    bcs b08_loc_8377
b08_loc_8374:
    jsr b08_sub_8583
b08_loc_8377:
    lda $0738,x
    sec
    sbc $C7
    sta $0738,x
    beq b08_loc_8385
    bcc b08_loc_8385
b08_loc_8384:
    rts
b08_loc_8385:
    jsr b08_sub_8556
    cmp #$20
    bcs b08_loc_8392
    jsr b08_sub_845B
    jmp b08_loc_8385
b08_loc_8392:
    pha
    rol a
    rol a
    rol a
    rol a
    and #$07
    tay
    dey
    lda $0730,x
    asl a
    asl a
    bpl b08_loc_83A7
    lda b08_dat_856D,y
    bne b08_loc_83BE
b08_loc_83A7:
    asl a
    asl a
    lda b08_dat_8574,y
    bcc b08_loc_83BE
    sta $C3
    lda $0730,x
    and #$EF
    sta $0730,x
    lda $C3
    lsr a
    clc
    adc $C3
b08_loc_83BE:
    clc
    adc $0738,x
    sta $0738,x
    tay
    pla
    and #$1F
    bne b08_loc_83D1
    jsr b08_sub_8583
    jmp b08_loc_8455
b08_loc_83D1:
    pha
    sty $C4
    lda $073C,x
    sta $C1
    jsr b08_sub_8006
    lda $C1
    bne b08_loc_83E2
    lda #$01
b08_loc_83E2:
    sta $0740,x
    pla
    tay
    dey
    lda $0730,x
    bpl b08_loc_83F8
    lda $0718,x
    bne b08_loc_840D
    jsr b08_sub_8624
    jmp b08_loc_8442
b08_loc_83F8:
    jsr b08_sub_858E
    lda $CF
    lsr a
    bcs b08_loc_840D
    sty $C3
    txa
    and #$03
    tay
    lda #$FF
    sta $077C,y
    ldy $C3
b08_loc_840D:
    txa
    and #$03
    bne b08_loc_841F
    sta $C3
    tya
    and #$0F
    eor #$0F
    jsr b08_sub_8616
    jmp b08_loc_8442
b08_loc_841F:
    lda #$08
    sta $C4
    lda $0730,x
    bit $C4
    beq b08_loc_842D
    clc
    adc #$02
b08_loc_842D:
    sty $C3
    and #$07
    tay
    lda $C3
    clc
    adc b08_dat_857B,y
    clc
    adc $CB
    clc
    adc $0734,x
    jsr b08_sub_85BE
b08_loc_8442:
    lda $0730,x
    tay
    and #$40
    asl a
    sta $C4
    tya
    and #$7F
    ora $C4
    sta $0730,x
    bpl b08_loc_845A
b08_loc_8455:
    lda #$FF
    sta $0740,x
b08_loc_845A:
    rts

b08_sub_845B:
    cmp #$04
    bcc b08_loc_8468
    sta $C4
    jsr b08_sub_8556
    sta $C3
    lda $C4
b08_loc_8468:
    jsr b08_jump_engine
b08_tbl_846B:
    .word b08_loc_849D
    .word b08_loc_84A1
    .word b08_loc_84A5
    .word b08_loc_84AC
    .word b08_sub_8539
    .word b08_loc_84B5
    .word b08_loc_84C3
    .word b08_loc_863A
    .word b08_loc_864F
    .word b08_loc_84C9
    .word b08_loc_84D4
    .word b08_loc_84D9
    .word b08_loc_8681
    .word b08_loc_8687
    .word b08_loc_84DF
    .word b08_loc_84E3
    .word b08_loc_84E7
    .word b08_loc_84EB
    .word b08_loc_84DF
    .word b08_loc_84E3
    .word b08_loc_84E7
    .word b08_loc_84EB
    .word b08_loc_851E
    .word b08_loc_8544
    .word b08_loc_868D
b08_loc_849D:
    lda #$20
    bne b08_loc_84AE
b08_loc_84A1:
    lda #$40
    bne b08_loc_84AE
b08_loc_84A5:
    lda #$10
    ora $0730,x
    bne b08_loc_84B1
b08_loc_84AC:
    lda #$08
b08_loc_84AE:
    eor $0730,x
b08_loc_84B1:
    sta $0730,x
    rts
b08_loc_84B5:
    lda #$00
    sta $C8
    jsr b08_sub_8556
    ldy $C3
    sta $CA
    sty $C9
    rts
b08_loc_84C3:
    lda $C3
    sta $073C,x
    rts
b08_loc_84C9:
    lda $0730,x
    and #$F8
    ora $C3
    sta $0730,x
    rts
b08_loc_84D4:
    lda $C3
    sta $CB
    rts
b08_loc_84D9:
    lda $C3
    sta $0734,x
    rts
b08_loc_84DF:
    lda #$00
    beq b08_loc_84ED
b08_loc_84E3:
    lda #$04
    bne b08_loc_84ED
b08_loc_84E7:
    lda #$08
    bne b08_loc_84ED
b08_loc_84EB:
    lda #$0C
b08_loc_84ED:
    sta $C2
    txa
    clc
    adc $C2
    tay
    lda $C4
    cmp #$12
    bcs b08_loc_850B
    lda $0744,y
    sec
    sbc #$01
    bcs b08_loc_8504
    lda $C3
b08_loc_8504:
    sta $0744,y
    beq b08_loc_852A
    bne b08_loc_8519
b08_loc_850B:
    lda $0744,y
    sec
    sbc #$01
    bne b08_loc_852A
    sta $0744,y
    jsr b08_sub_8539
b08_loc_8519:
    jsr b08_sub_8556
    sta $C3
b08_loc_851E:
    jsr b08_sub_8556
    sta $0728,x
    lda $C3
    sta $072C,x
    rts
b08_loc_852A:
    lda #$02
    clc
    adc $0728,x
    sta $0728,x
    bcc b08_loc_8538
    inc $072C,x
b08_loc_8538:
    rts

b08_sub_8539:
    lda $0730,x
    and #$97
    ora $C3
    sta $0730,x
    rts
b08_loc_8544:
    pla
    pla
    lda #$00
    sta $0728,x
    sta $072C,x
    lda $CF
    lsr a
    bcs b08_loc_856C
    jmp b08_sub_80A3

b08_sub_8556:
    lda $0728,x
    ldy $072C,x
    sta $C1
    sty $C2
    ldy #$00
    lda ($C1),y
    inc $0728,x
    bne b08_loc_856C
    inc $072C,x
b08_loc_856C:
    rts
b08_dat_856D:
    .byte $02,$04,$08,$10,$20,$40,$80
b08_dat_8574:
    .byte $03,$06,$0C,$18,$30,$60,$C0
b08_dat_857B:
    .byte $00,$0C,$18,$24,$30,$3C,$48,$54

b08_sub_8583:
    lda $0704,x
    and #$F8
    ora #$03
    sta $0704,x
    rts

b08_sub_858E:
    tya
    pha
    ldy #$00
    lda $0704,x
    and #$F8
    sta $0704,x
    cpx #$29
    beq b08_loc_85B0
    cpx #$01
    bne b08_loc_85B7
    lda $D3
    sta $C1
    lda $070C,x
    sta $C4
    jsr b08_sub_8006
    ldy $C1
b08_loc_85B0:
    iny
    inc $0704,x
    inc $0704,x
b08_loc_85B7:
    tya
    sta $0710,x
    pla
    tay
    rts

b08_sub_85BE:
    cmp #$60
    bcc b08_loc_85C4
    lda #$5F
b08_loc_85C4:
    sta $C3
    inc $C3
    cpx #$28
    bcc b08_loc_860A
    lda $071C,x
    beq b08_loc_85FD
    cmp $C3
    bne b08_loc_85DC
    lda $0730,x
    bpl b08_loc_85FD
    bmi b08_sub_8624
b08_loc_85DC:
    lda $0718,x
    beq b08_loc_85FD
    bcs b08_loc_85E7
    ora #$80
    bne b08_loc_85E9
b08_loc_85E7:
    and #$7F
b08_loc_85E9:
    sta $0718,x
    lda $0704,x
    ora #$20
    sta $0704,x
    lda $C3
    ldy $071C,x
    sty $C3
    bne b08_loc_8607
b08_loc_85FD:
    lda $0704,x
    and #$DF
    sta $0704,x
    lda $C3
b08_loc_8607:
    sta $071C,x
b08_loc_860A:
    asl $C3
    ldy $C3
    lda b08_dat_891C,y
    sta $C3
    lda b08_dat_891D,y

b08_sub_8616:
    sta $0724,x
    lda $C3
    sta $0720,x
    ldy #$04
    lda ($C5),y
    bmi b08_loc_862C

b08_sub_8624:
    lda $0704,x
    and #$08
    bne b08_loc_862C
    rts
b08_loc_862C:
    lda #$00
    sta $0708,x
    lda $0704,x
    and #$37
    sta $0704,x
    rts
b08_loc_863A:
    cpx #$01
    bne b08_loc_8642
    lda $C3
    bne b08_loc_864B
b08_loc_8642:
    lda $070C,x
    and #$C0
    ora $C3
    ora #$30
b08_loc_864B:
    sta $070C,x
    rts
b08_loc_864F:
    inc $C3
    lda $C3
    cmp $0700,x
    beq b08_loc_8680
    sta $0700,x
    tay
    lda $0704,x
    ora #$08
    sta $0704,x

b08_sub_8664:
    dey
    lda #$00
    sta $C3
    tya
    asl a
    rol $C3
    asl a
    rol $C3
    asl a
    rol $C3
    clc
    adc b08_dat_8A02
    sta $C5
    lda $C3
    adc b08_dat_8A01
    sta $C6
b08_loc_8680:
    rts
b08_loc_8681:
    lda $C3
    sta $0714,x
    rts
b08_loc_8687:
    lda $C3
    sta $0718,x
    rts
b08_loc_868D:
    lda $070C,x
    and #$0F
    ora $C3
    ora #$30
    sta $070C,x
    rts

b08_sub_869A:
    lda $0710,x
    sta $C4
    lda $0704,x
    and #$07
    jsr b08_jump_engine
b08_tbl_86A7:
    .word b08_loc_86B1
    .word b08_loc_86C6
    .word b08_loc_8700
    .word b08_loc_86E2
    .word b08_loc_88F5
b08_loc_86B1:
    ldy #$00
    lda ($C5),y
    tay
    lda $C4
    clc
    adc b08_dat_88F6,y
    bcs b08_loc_86C2
    cmp #$F0
    bcc b08_loc_86FD
b08_loc_86C2:
    lda #$F0
    bne b08_loc_86FA
b08_loc_86C6:
    ldy #$01
    lda ($C5),y
    beq b08_loc_86DB
    tay
    lda $C4
    sec
    sbc b08_dat_88F6,y
    bcc b08_loc_86DB
    ldy #$02
    cmp ($C5),y
    bcs b08_loc_86FD
b08_loc_86DB:
    ldy #$02
    lda ($C5),y
    jmp b08_loc_86FA
b08_loc_86E2:
    txa
    and #$03
    cmp #$01
    beq b08_loc_86F8
    ldy #$03
    lda ($C5),y
    beq b08_loc_8700
    tay
    lda $C4
    sec
    sbc b08_dat_88F6,y
    bcs b08_loc_86FD
b08_loc_86F8:
    lda #$00
b08_loc_86FA:
    inc $0704,x
b08_loc_86FD:
    sta $0710,x
b08_loc_8700:
    cpx #$28
    bcc b08_loc_8718
    lda $CF
    lsr a
    bcc b08_loc_870C
    jmp b08_loc_8881
b08_loc_870C:
    lda $CD
    ldy $CC
    bmi b08_loc_8714
    eor #$FF
b08_loc_8714:
    cmp #$FF
    bne b08_loc_8721
b08_loc_8718:
    txa
    and #$03
    cmp #$01
    bne b08_loc_8741
    beq b08_loc_8733
b08_loc_8721:
    cpx #$29
    bne b08_loc_873C
    sta $C4
    lda $0740,x
    sta $C1
    jsr b08_sub_8006
    lda $C1
    beq b08_loc_878B
b08_loc_8733:
    lda $0710,x
    beq b08_loc_878B
    lda #$FF
    bne b08_loc_878B
b08_loc_873C:
    cmp $0710,x
    bcc b08_loc_8744
b08_loc_8741:
    lda $0710,x
b08_loc_8744:
    lsr a
    lsr a
    lsr a
    lsr a
    eor #$0F
    sta $C3
    ldy #$06
    lda ($C5),y
    cmp #$05
    bcc b08_loc_8778
    sta $C4
    ldy $0708,x
    lda $0704,x
    asl a
    asl a
    tya
    bcc b08_loc_8763
    eor #$FF
b08_loc_8763:
    beq b08_loc_8778
    sta $C1
    jsr b08_sub_8006
    lda $C1
    lsr a
    lsr a
    cmp #$10
    bcs b08_loc_8786
    cmp $C3
    bcc b08_loc_8778
    sta $C3
b08_loc_8778:
    lda #$10
    sta $C4
    lda $070C,x
    sec
    sbc $C3
    bit $C4
    bne b08_loc_878B
b08_loc_8786:
    lda $070C,x
    and #$F0
b08_loc_878B:
    ldy #$00
    jsr b08_sub_80B7
    txa
    and #$03
    tay
    lda $077C,y
    bmi b08_loc_87ED
    ldy #$05
    lda ($C5),y
    beq b08_loc_87ED
    sta $C4
    ldy $0708,x
    lda $0704,x
    asl a
    asl a
    tya
    bcc b08_loc_87AE
    eor #$FF
b08_loc_87AE:
    beq b08_loc_87ED
    sta $C1
    jsr b08_sub_8006
    lda $C1
    lsr a
    ror $C2
    lsr a
    ror $C2
    lsr a
    ror $C2
    lsr a
    ror $C2
    tay
    ora $C2
    beq b08_loc_87ED
    lda $0704,x
    bmi b08_loc_87DB
    clc
    lda $C2
    adc $0720,x
    sta $C2
    tya
    adc $0724,x
    bne b08_loc_87EA
b08_loc_87DB:
    sec
    lda $0720,x
    sbc $C2
    sta $C2
    lda $0724,x
    sty $C1
    sbc $C1
b08_loc_87EA:
    tay
    bne b08_loc_87F5
b08_loc_87ED:
    lda $0720,x
    sta $C2
    ldy $0724,x
b08_loc_87F5:
    cpx #$28
    bcs b08_loc_8816
    lda $D6
    bpl b08_loc_8816
    lda $D8
    beq b08_loc_8816
    sta $C4
    sty $C1
    lda $C2
    pha
    jsr b08_sub_8006
    pla
    clc
    adc $C2
    sta $C2
    lda #$00
    adc $C1
    tay
b08_loc_8816:
    txa
    and #$03
    bne b08_loc_882A
    tya
    and #$0F
    ldy #$07
    ora ($C5),y
    sta $C2
    lda #$00
    sta $C1
    beq b08_loc_8865
b08_loc_882A:
    tya
    ldy #$08
b08_loc_882D:
    dey
    cmp b08_dat_8916,y
    bcc b08_loc_882D
    sta $C1
    tya
    clc
    adc $C1
    tay
    and #$07
    clc
    adc #$07
    sta $C1
    tya
    and #$38
    eor #$38
    beq b08_loc_8851
b08_loc_8848:
    lsr $C1
    ror $C2
    sec
    sbc #$08
    bne b08_loc_8848
b08_loc_8851:
    ldy #$00
    lda $0714,x
    beq b08_loc_8865
    bpl b08_loc_885B
    dey
b08_loc_885B:
    clc
    adc $C2
    sta $C2
    tya
    adc $C1
    sta $C1
b08_loc_8865:
    ldy #$02
    lda $C2
    jsr b08_sub_80B7
    txa
    and #$03
    tay
    lda $C1
    cmp $077C,y
    beq b08_loc_8881
    sta $077C,y
    ora #$08
    ldy #$03
    jsr b08_sub_80B7
b08_loc_8881:
    lda $0704,x
    and #$20
    beq b08_loc_88DB
    lda $0718,x
    beq b08_loc_88D3
    ldy #$00
    asl a
    php
    bcc b08_loc_8899
    eor #$FF
    clc
    adc #$01
    dey
b08_loc_8899:
    clc
    adc $0720,x
    sta $0720,x
    tya
    adc $0724,x
    sta $0724,x
    lda $071C,x
    asl a
    tay
    sec
    lda $0720,x
    sbc b08_dat_891C,y
    lda $0724,x
    and #$3F
    sbc b08_dat_891D,y
    lda #$FF
    adc #$00
    plp
    adc #$00
    bne b08_loc_88DB
    txa
    beq b08_loc_88DB
    lda b08_dat_891C,y
    sta $0720,x
    lda b08_dat_891D,y
    sta $0724,x
b08_loc_88D3:
    lda $0704,x
    and #$DF
    sta $0704,x
b08_loc_88DB:
    ldy #$04
    lda ($C5),y
    and #$7F
    beq b08_loc_88F5
    clc
    adc $0708,x
    sta $0708,x
    bcc b08_loc_88F5
    lda $0704,x
    clc
    adc #$40
    sta $0704,x
b08_loc_88F5:
    rts
b08_dat_88F6:
    .byte $00,$01,$02,$03,$04,$05,$06,$07,$08,$09,$0A,$0B,$0C,$0E,$0F,$10
    .byte $12,$13,$14,$16,$18,$1B,$1E,$23,$28,$30,$3C,$50,$7E,$7F,$FE,$FF
b08_dat_8916:
    .byte $00,$07,$0E,$15,$1C,$23
b08_dat_891C:
    .byte $2A
b08_dat_891D:
    .byte $31,$5C,$37,$9C,$36,$E7,$35,$3C,$35,$9B,$34,$02,$34,$72,$33,$EA
    .byte $32,$6A,$32,$F1,$31,$80,$31,$14,$31,$5C,$30,$9C,$2F,$E7,$2E,$3C
    .byte $2E,$9B,$2D,$02,$2D,$72,$2C,$EA,$2B,$6A,$2B,$F1,$2A,$80,$2A,$14
    .byte $2A,$5C,$29,$9C,$28,$E7,$27,$3C,$27,$9B,$26,$02,$26,$72,$25,$EA
    .byte $24,$6A,$24,$F1,$23,$80,$23,$14,$23,$5C,$22,$9C,$21,$E7,$20,$3C
    .byte $20,$9B,$1F,$02,$1F,$72,$1E,$EA,$1D,$6A,$1D,$F1,$1C,$80,$1C,$14
    .byte $1C,$5C,$1B,$9C,$1A,$E7,$19,$3C,$19,$9B,$18,$02,$18,$72,$17,$EA
    .byte $16,$6A,$16,$F1,$15,$80,$15,$14,$15,$5C,$14,$9C,$13,$E7,$12,$3C
    .byte $12,$9B,$11,$02,$11,$72,$10,$EA,$0F,$6A,$0F,$F1,$0E,$80,$0E,$14
    .byte $0E,$5C,$0D,$9C,$0C,$E7,$0B,$3C,$0B,$9B,$0A,$02,$0A,$72,$09,$EA
    .byte $08,$6A,$08,$F1,$07,$80,$07,$14,$07,$5C,$06,$9C,$05,$E7,$04,$3C
    .byte $04,$9B,$03,$02,$03,$72,$02,$EA,$01,$6A,$01,$F1,$00,$80,$00,$14
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00
b08_dat_8A00:
    .byte $35
b08_dat_8A01:
    .byte $8A
b08_dat_8A02:
    .byte $6D
b08_dat_8A03:
    .byte $8C
b08_dat_8A04:
    .byte $05,$8E,$BD,$91,$34,$94,$54,$96,$D1,$98,$2E,$9A,$C2,$9D,$42,$9F
    .byte $DC,$A1,$6D,$A3,$B3,$A6,$DF,$A8,$DB,$AA,$61,$AC,$23,$AC,$C3,$AD
    .byte $C0,$00,$00,$AD,$D7,$AD,$E7,$AD,$FB,$AE,$0A,$AE,$1B,$AE,$33,$AE
    .byte $42,$AE,$55,$AE,$65,$AE,$82,$AE,$93,$AE,$A3,$AE,$B4,$00,$00,$00
    .byte $00,$AE,$C4,$AE,$D4,$AE,$E5,$AF,$4C,$AF,$5D,$AF,$B6,$AF,$C7,$AF
    .byte $D8,$AF,$F1,$B0,$1B,$B0,$3B,$B1,$11,$B3,$CE,$B5,$54,$B7,$ED,$B8
    .byte $EF,$B9,$30,$B9,$3C,$B9,$70,$B9,$9E,$1F,$1E,$80,$02,$9E,$00,$49
    .byte $00,$1F,$1F,$F0,$08,$B5,$00,$17,$00,$1F,$18,$00,$0A,$9D,$64,$00
    .byte $00,$1C,$05,$B0,$02,$87,$00,$36,$00,$1F,$1C,$A0,$03,$E8,$01,$23
    .byte $00,$1F,$00,$F0,$01,$D1,$00,$16,$00,$1D,$1F,$F0,$01,$FF,$02,$14
    .byte $00,$1F,$10,$00,$01,$A4,$00,$60,$00,$1E,$1F,$F0,$09,$D6,$01,$0B
    .byte $00,$1F,$17,$A0,$07,$FF,$01,$00,$00,$1F,$15,$C0,$09,$89,$00,$29
    .byte $00,$1F,$18,$B0,$0C,$FF,$04,$00,$00,$1F,$1A,$30,$02,$86,$03,$00
    .byte $00,$13,$1B,$80,$04,$FF,$08,$00,$00,$1F,$0F,$40,$04,$E0,$7F,$00
    .byte $00,$1D,$0E,$90,$07,$EB,$01,$00,$00,$1F,$01,$00,$03,$EE,$01,$00
    .byte $00,$10,$01,$D0,$03,$80,$00,$00,$80,$1F,$07,$00,$01,$FF,$7F,$3D
    .byte $80,$1F,$00,$F0,$02,$0A,$00,$42,$80,$1F,$17,$D0,$01,$00,$00,$00
    .byte $00,$1F,$17,$C0,$0C,$80,$00,$00,$00,$1F,$01,$00,$07,$6C,$01,$00
    .byte $00,$1F,$00,$F0,$19,$9E,$50,$00,$00,$1F,$16,$A0,$05,$00,$00,$00
    .byte $80,$1F,$00,$F0,$1F,$84,$00,$37,$00,$1F,$00,$F0,$1F,$BF,$29,$00
    .byte $00,$1F,$00,$F0,$04,$89,$00,$43,$00,$1F,$1A,$80,$03,$BC,$00,$38
    .byte $00,$1F,$13,$70,$04,$FF,$00,$14,$80,$1F,$1F,$F0,$08,$82,$5F,$18
    .byte $00,$1F,$01,$10,$01,$00,$00,$00,$00,$1F,$1B,$50,$04,$00,$00,$00
    .byte $00,$1F,$01,$D0,$0A,$93,$33,$00,$00,$1F,$14,$E0,$05,$DF,$50,$1F
    .byte $00,$1B,$0E,$C0,$0D,$A8,$2E,$2A,$00,$1F,$1C,$B0,$0D,$00,$00,$00
    .byte $00,$1F,$0D,$10,$02,$9B,$00,$5A,$00,$1E,$11,$C0,$03,$99,$01,$38
    .byte $00,$1F,$0D,$00,$13,$AA,$7F,$00,$00,$1F,$14,$00,$0A,$DF,$41,$00
    .byte $00,$1F,$14,$00,$0A,$DF,$41,$00,$00,$1F,$10,$C0,$0C,$93,$7E,$00
    .byte $00,$1F,$00,$F0,$05,$FF,$00,$2D,$00,$1F,$00,$F0,$03,$FF,$00,$23
    .byte $00,$1F,$00,$F0,$05,$E1,$0D,$00,$00,$1F,$01,$00,$09,$94,$0C,$00
    .byte $00,$1F,$01,$00,$02,$A8,$00,$2D,$00,$1F,$1E,$D0,$0B,$8A,$46,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$8C,$0E,$8C,$A2,$8D,$D1,$8E,$5B,$05,$01,$D8,$06,$64,$07
    .byte $0F,$08,$04,$09,$02,$0A,$FB,$04,$20,$04,$20,$7F,$03,$68,$86,$83
    .byte $00,$C4,$00,$84,$83,$03,$97,$00,$D9,$72,$74,$75,$77,$79,$7B,$7C
    .byte $7E,$00,$03,$88,$86,$83,$00,$C4,$00,$84,$83,$03,$97,$00,$F4,$00
    .byte $7B,$7C,$9B,$97,$99,$97,$94,$95,$97,$99,$9B,$9C,$9E,$00,$5F,$01
    .byte $03,$48,$68,$01,$A8,$00,$67,$66,$65,$00,$01,$C4,$00,$01,$84,$83
    .byte $84,$81,$03,$97,$99,$00,$B2,$B9,$FB,$0E,$01,$8C,$1D,$04,$28,$88
    .byte $88,$80,$00,$C0,$00,$AD,$01,$8B,$02,$00,$01,$CB,$00,$80,$88,$86
    .byte $0E,$01,$8C,$71,$88,$88,$80,$00,$C0,$AD,$00,$AD,$AB,$A8,$00,$01
    .byte $C6,$02,$01,$C6,$00,$A4,$81,$00,$E0,$E0,$16,$8C,$1B,$17,$08,$64
    .byte $07,$0F,$08,$04,$09,$01,$04,$20,$04,$20,$04,$20,$94,$99,$94,$9B
    .byte $94,$9C,$0F,$01,$8C,$AE,$04,$20,$92,$97,$92,$99,$92,$9B,$0F,$01
    .byte $8C,$BA,$0E,$01,$8C,$AC,$04,$20,$90,$95,$90,$97,$90,$99,$0E,$01
    .byte $8C,$CA,$04,$20,$90,$94,$90,$95,$90,$97,$0E,$01,$8C,$D6,$04,$20
    .byte $92,$96,$92,$97,$92,$99,$0E,$01,$8C,$E2,$00,$B4,$B9,$B8,$B4,$04
    .byte $20,$99,$9B,$9C,$03,$88,$86,$8B,$88,$8F,$8B,$8D,$88,$84,$12,$28
    .byte $8D,$30,$09,$02,$18,$40,$06,$96,$08,$00,$66,$66,$6B,$6B,$6A,$6A
    .byte $68,$68,$66,$66,$6B,$6B,$6A,$6A,$68,$68,$6F,$6F,$6B,$6B,$66,$66
    .byte $68,$68,$09,$01,$18,$00,$08,$04,$0E,$01,$8C,$F3,$09,$02,$18,$40
    .byte $06,$96,$08,$00,$6B,$6B,$72,$72,$70,$70,$6F,$6F,$6B,$6B,$70,$70
    .byte $6F,$6F,$6B,$6B,$66,$66,$64,$64,$63,$63,$03,$77,$77,$09,$01,$18
    .byte $00,$08,$04,$03,$8D,$8B,$88,$89,$88,$84,$81,$83,$84,$86,$88,$89
    .byte $04,$28,$6B,$70,$0E,$05,$8D,$64,$04,$28,$68,$6B,$0E,$05,$8D,$6C
    .byte $8D,$8C,$8D,$8A,$88,$8A,$00,$A1,$A6,$CD,$CC,$04,$28,$09,$01,$18
    .byte $00,$08,$04,$8D,$8D,$80,$00,$C0,$00,$B0,$01,$8E,$00,$01,$CE,$18
    .byte $C0,$09,$02,$06,$C8,$08,$00,$00,$03,$6E,$70,$72,$74,$75,$77,$79
    .byte $7A,$7C,$00,$5E,$03,$48,$49,$4B,$0F,$01,$8D,$7F,$09,$01,$08,$04
    .byte $18,$00,$00,$90,$90,$80,$00,$C0,$B0,$00,$B4,$B2,$AF,$00,$01,$CD
    .byte $02,$01,$CD,$00,$AC,$88,$00,$E0,$E0,$16,$8C,$AA,$17,$06,$C8,$08
    .byte $01,$09,$03,$04,$20,$04,$20,$04,$20,$8D,$8D,$8D,$B9,$8D,$8D,$8D
    .byte $8D,$B9,$8D,$10,$02,$8D,$DB,$8B,$8B,$8B,$B7,$8B,$8B,$8B,$8B,$B7
    .byte $8B,$89,$89,$89,$B5,$89,$89,$89,$89,$B5,$89,$84,$84,$84,$B0,$84
    .byte $84,$84,$84,$B0,$84,$86,$86,$86,$B2,$86,$86,$86,$86,$B2,$86,$88
    .byte $88,$88,$B4,$88,$88,$88,$88,$B4,$88,$0F,$01,$8D,$D9,$04,$20,$8D
    .byte $8D,$8D,$B9,$8D,$8D,$8D,$8D,$B9,$8D,$10,$03,$8E,$21,$86,$86,$86
    .byte $B2,$86,$86,$86,$86,$B2,$86,$B5,$B4,$B0,$00,$AE,$AE,$AE,$AE,$AE
    .byte $00,$A8,$8D,$04,$20,$8D,$8D,$8D,$B9,$8D,$8D,$8D,$8D,$B9,$8D,$10
    .byte $01,$8E,$47,$16,$8D,$D7,$17,$06,$96,$07,$0D,$08,$02,$04,$20,$04
    .byte $20,$04,$20,$86,$80,$80,$AD,$86,$80,$86,$80,$AD,$80,$10,$02,$8E
    .byte $65,$86,$80,$80,$8D,$80,$86,$80,$86,$80,$8D,$8D,$8D,$11,$03,$8E
    .byte $63,$04,$20,$86,$80,$80,$AC,$86,$80,$86,$80,$AC,$86,$11,$04,$8E
    .byte $85,$A5,$A6,$A8,$00,$A6,$A6,$A6,$A6,$00,$86,$8D,$86,$8D,$8D,$8D
    .byte $86,$80,$80,$AC,$86,$80,$86,$80,$AC,$80,$86,$80,$80,$AC,$86,$80
    .byte $86,$80,$8C,$8C,$8C,$16,$8E,$61,$17,$00,$8E,$C6,$8F,$95,$90,$7C
    .byte $91,$09,$05,$01,$99,$07,$0F,$09,$01,$04,$28,$04,$28,$06,$C8,$18
    .byte $00,$08,$00,$04,$28,$6C,$67,$68,$62,$63,$6D,$00,$A0,$0F,$01,$8E
    .byte $D7,$00,$6C,$67,$68,$62,$63,$6D,$6E,$69,$68,$6B,$6A,$01,$69,$00
    .byte $01,$C9,$0E,$01,$8E,$CF,$04,$28,$18,$00,$08,$00,$04,$28,$70,$71
    .byte $0F,$05,$8F,$00,$04,$08,$50,$51,$0F,$07,$8F,$08,$18,$C0,$08,$2C
    .byte $00,$6D,$60,$69,$60,$68,$60,$02,$00,$C7,$0E,$01,$8E,$FA,$18,$00
    .byte $08,$00,$6B,$02,$96,$63,$02,$8E,$6A,$02,$95,$69,$02,$94,$68,$02
    .byte $93,$62,$02,$8D,$62,$02,$8D,$63,$02,$8E,$00,$63,$6E,$67,$72,$66
    .byte $71,$75,$76,$75,$76,$75,$76,$04,$08,$55,$56,$0F,$07,$8F,$4B,$04
    .byte $00,$55,$56,$0F,$0B,$8F,$53,$18,$40,$08,$2C,$00,$55,$57,$59,$5B
    .byte $5D,$5F,$03,$49,$4B,$4D,$4F,$51,$53,$18,$00,$08,$2B,$98,$97,$09
    .byte $02,$8E,$00,$CD,$00,$8C,$8B,$8E,$8D,$18,$C0,$06,$78,$09,$01,$08
    .byte $2C,$03,$93,$98,$97,$00,$01,$D2,$00,$B2,$00,$01,$F2,$16,$8E,$CD
    .byte $17,$07,$0F,$09,$01,$04,$20,$04,$20,$06,$C8,$18,$00,$08,$00,$7A
    .byte $75,$74,$77,$76,$75,$00,$A0,$00,$7A,$75,$74,$77,$76,$75,$00,$A0
    .byte $A0,$00,$78,$73,$74,$6E,$6F,$79,$7A,$75,$74,$77,$D6,$0E,$01,$8F
    .byte $9B,$04,$20,$08,$00,$78,$78,$73,$73,$74,$74,$6E,$6E,$6F,$6F,$79
    .byte $79,$7A,$7A,$75,$75,$03,$68,$68,$6B,$6B,$6A,$6A,$75,$75,$08,$2C
    .byte $6B,$60,$65,$60,$64,$60,$02,$00,$C3,$0E,$01,$8F,$C5,$18,$00,$08
    .byte $00,$0C,$02,$6B,$02,$96,$63,$02,$8E,$6A,$02,$95,$69,$02,$94,$68
    .byte $02,$93,$62,$02,$8D,$62,$02,$8D,$63,$02,$8E,$00,$63,$6E,$67,$72
    .byte $66,$71,$75,$76,$75,$76,$75,$76,$00,$55,$56,$55,$56,$55,$56,$55
    .byte $56,$55,$56,$55,$56,$55,$56,$55,$56,$49,$4A,$49,$4A,$49,$4A,$49
    .byte $4A,$49,$4A,$49,$4A,$49,$4A,$49,$4A,$49,$4A,$49,$4A,$49,$4A,$49
    .byte $4A,$0C,$00,$18,$C0,$08,$2C,$00,$03,$4E,$50,$52,$54,$56,$58,$5A
    .byte $5C,$5E,$03,$48,$4A,$4C,$18,$00,$8D,$8C,$8F,$00,$CE,$00,$8D,$8C
    .byte $8F,$8D,$18,$C0,$06,$78,$08,$2C,$03,$87,$8C,$8B,$00,$01,$C6,$00
    .byte $A6,$00,$01,$E6,$16,$8F,$99,$17,$06,$E6,$08,$00,$09,$03,$04,$00
    .byte $04,$00,$A3,$43,$45,$44,$01,$46,$01,$86,$A3,$43,$45,$44,$01,$46
    .byte $01,$86,$0E,$03,$90,$84,$04,$00,$A3,$43,$45,$44,$01,$46,$01,$86
    .byte $A3,$43,$45,$44,$46,$0B,$05,$09,$01,$06,$C8,$50,$0D,$7D,$46,$0D
    .byte $00,$4B,$0D,$7D,$44,$0D,$00,$4A,$0D,$7D,$02,$63,$80,$0B,$00,$09
    .byte $03,$06,$E6,$0D,$00,$43,$45,$44,$01,$46,$01,$86,$43,$45,$44,$01
    .byte $46,$01,$86,$43,$45,$44,$01,$46,$01,$86,$0E,$01,$90,$9A,$04,$00
    .byte $A3,$43,$45,$44,$01,$46,$01,$86,$A3,$43,$45,$44,$01,$46,$01,$86
    .byte $0E,$04,$90,$E2,$00,$83,$87,$8C,$8B,$00,$01,$C6,$00,$A6,$00,$01
    .byte $E6,$16,$90,$82,$17,$07,$0C,$08,$29,$04,$00,$04,$00,$E0,$0E,$03
    .byte $91,$0F,$04,$00,$06,$E6,$02,$C0,$80,$00,$68,$68,$63,$00,$A1,$02
    .byte $C0,$0E,$01,$91,$16,$04,$00,$E0,$0E,$06,$91,$29,$16,$91,$0D,$17
    .byte $00,$91,$3D,$92,$06,$92,$F6,$93,$B3,$05,$02,$00,$06,$32,$07,$0C
    .byte $08,$01,$09,$01,$18,$40,$04,$00,$04,$00,$02,$9D,$7D,$9D,$9D,$9B
    .byte $9D,$9E,$03,$88,$8A,$88,$86,$85,$0E,$01,$91,$4C,$80,$03,$97,$99
    .byte $06,$AA,$02,$01,$BB,$02,$01,$DB,$06,$32,$80,$97,$99,$BB,$03,$8A
    .byte $A8,$8A,$88,$86,$85,$02,$85,$65,$85,$85,$83,$85,$86,$88,$8A,$88
    .byte $86,$85,$02,$85,$65,$85,$85,$83,$85,$04,$00,$9E,$03,$88,$6A,$18
    .byte $00,$76,$96,$18,$40,$83,$85,$0E,$01,$91,$8D,$86,$88,$8A,$8B,$8D
    .byte $8F,$04,$08,$06,$E6,$F1,$06,$64,$A0,$AD,$AF,$B1,$06,$AA,$02,$AF
    .byte $01,$88,$C8,$12,$48,$91,$C1,$01,$E8,$0E,$01,$91,$A5,$02,$01,$C8
    .byte $8A,$8C,$04,$08,$06,$32,$02,$8D,$6D,$8D,$6C,$6D,$8C,$A8,$06,$AA
    .byte $01,$8A,$12,$48,$91,$E5,$02,$01,$CA,$06,$32,$8A,$8C,$0E,$01,$91
    .byte $C6,$06,$E6,$01,$EA,$06,$64,$B4,$B3,$B1,$AF,$02,$8D,$06,$AA,$01
    .byte $6A,$02,$01,$CA,$02,$01,$CC,$02,$CC,$02,$CC,$02,$01,$CC,$16,$91
    .byte $4A,$17,$07,$0C,$08,$01,$09,$01,$04,$00,$04,$00,$06,$32,$02,$96
    .byte $76,$96,$96,$94,$96,$97,$99,$9B,$99,$97,$96,$0E,$01,$92,$0E,$80
    .byte $94,$96,$06,$AA,$02,$01,$B7,$02,$01,$D7,$06,$32,$80,$94,$96,$B7
    .byte $9E,$B9,$9E,$99,$96,$97,$02,$96,$76,$96,$96,$94,$96,$97,$99,$9B
    .byte $99,$97,$96,$02,$96,$76,$96,$96,$94,$96,$04,$00,$97,$99,$7B,$18
    .byte $00,$03,$6F,$8F,$18,$40,$03,$94,$96,$0E,$01,$92,$4E,$97,$99,$9B
    .byte $9C,$9E,$03,$88,$06,$AA,$02,$AA,$02,$AC,$01,$AD,$01,$AD,$AA,$AC
    .byte $AD,$06,$1E,$68,$6A,$68,$67,$65,$67,$68,$6A,$6C,$6D,$6F,$71,$73
    .byte $74,$76,$01,$78,$01,$78,$74,$71,$06,$AA,$01,$6C,$02,$01,$CC,$02
    .byte $AA,$02,$AC,$01,$AD,$01,$AD,$AA,$AC,$AD,$02,$AC,$01,$03,$98,$D8
    .byte $01,$F8,$06,$32,$02,$03,$8A,$6A,$8A,$68,$6A,$88,$A3,$06,$AA,$01
    .byte $85,$02,$01,$C5,$06,$32,$85,$88,$02,$8A,$6A,$8A,$68,$6A,$88,$A3
    .byte $06,$AA,$01,$85,$01,$E5,$06,$32,$6C,$68,$71,$6C,$6A,$67,$6F,$6A
    .byte $68,$65,$6D,$68,$67,$63,$6C,$67,$06,$AA,$02,$C7,$60,$02,$83,$06
    .byte $32,$04,$08,$02,$88,$68,$88,$87,$85,$87,$0E,$03,$92,$E5,$16,$92
    .byte $0C,$17,$06,$E6,$08,$01,$09,$02,$04,$00,$04,$00,$02,$BB,$02,$BB
    .byte $0E,$03,$92,$FE,$04,$00,$02,$B9,$02,$B9,$0E,$02,$93,$08,$02,$B9
    .byte $B9,$9A,$04,$00,$02,$BB,$02,$BB,$0E,$04,$93,$16,$02,$BB,$B9,$97
    .byte $04,$00,$04,$00,$02,$96,$76,$A0,$80,$96,$76,$02,$99,$0E,$01,$93
    .byte $26,$04,$00,$02,$9D,$7D,$A0,$80,$9D,$7D,$02,$03,$88,$0E,$01,$93
    .byte $35,$0F,$01,$93,$24,$03,$8F,$6F,$6F,$8F,$6F,$6F,$8F,$6F,$6F,$6F
    .byte $79,$6F,$78,$6F,$6F,$8F,$8F,$6F,$6F,$8F,$6F,$6F,$6F,$79,$6F,$78
    .byte $96,$76,$76,$96,$76,$76,$96,$76,$76,$76,$03,$68,$03,$76,$7F,$76
    .byte $76,$96,$96,$76,$76,$96,$76,$76,$76,$03,$68,$03,$76,$7F,$71,$71
    .byte $7D,$71,$6C,$6C,$78,$6C,$6D,$6D,$79,$6D,$68,$68,$74,$68,$6F,$6F
    .byte $8F,$8F,$6F,$6F,$8F,$6F,$6F,$60,$02,$91,$04,$00,$76,$76,$03,$88
    .byte $87,$03,$76,$76,$03,$88,$87,$0E,$03,$93,$9E,$16,$92,$FC,$17,$07
    .byte $0A,$08,$02,$04,$00,$04,$00,$06,$32,$02,$A3,$02,$A0,$06,$14,$02
    .byte $A8,$02,$A0,$0E,$05,$93,$B9,$02,$A3,$02,$A0,$02,$A3,$A0,$06,$FF
    .byte $45,$45,$45,$45,$04,$00,$06,$32,$A5,$8C,$60,$06,$FF,$65,$65,$65
    .byte $65,$65,$8C,$60,$65,$85,$85,$06,$32,$8C,$80,$06,$FF,$60,$65,$85
    .byte $6C,$6C,$60,$6C,$0E,$03,$93,$D8,$04,$00,$06,$46,$83,$83,$8C,$83
    .byte $06,$FF,$63,$63,$63,$60,$6C,$6C,$60,$63,$06,$32,$83,$83,$8C,$06
    .byte $FF,$60,$63,$63,$63,$63,$60,$6F,$6C,$68,$65,$0E,$01,$93,$FC,$06
    .byte $46,$83,$83,$8A,$06,$FF,$63,$63,$60,$63,$63,$60,$06,$32,$8A,$83
    .byte $A3,$A3,$A3,$06,$FF,$63,$06,$14,$02,$8A,$06,$32,$02,$A3,$02,$AC
    .byte $02,$A3,$02,$AA,$02,$A3,$02,$AC,$02,$A3,$02,$AA,$16,$93,$B7,$17
    .byte $00,$94,$5D,$95,$00,$95,$F7,$96,$7D,$0A,$FB,$05,$01,$D8,$06,$AA
    .byte $07,$0C,$08,$01,$04,$00,$04,$00,$18,$40,$09,$02,$80,$96,$9D,$9B
    .byte $03,$A8,$80,$00,$67,$68,$67,$00,$85,$87,$83,$01,$85,$01,$85,$81
    .byte $01,$83,$02,$C3,$02,$01,$A3,$0E,$01,$94,$6A,$04,$00,$06,$32,$02
    .byte $96,$7B,$9B,$9B,$99,$98,$96,$98,$99,$98,$94,$96,$0E,$01,$94,$8F
    .byte $04,$00,$02,$9D,$03,$6A,$8A,$8A,$88,$87,$85,$87,$88,$87,$83,$85
    .byte $0E,$01,$94,$A4,$04,$08,$18,$C0,$06,$E6,$09,$01,$02,$CF,$80,$8D
    .byte $8F,$02,$B6,$80,$8D,$8F,$96,$80,$96,$96,$80,$00,$74,$76,$74,$00
    .byte $92,$80,$00,$71,$72,$71,$12,$28,$94,$EF,$02,$00,$CF,$80,$8D,$8F
    .byte $91,$8D,$88,$01,$EA,$01,$CA,$0E,$01,$94,$B8,$00,$B1,$8F,$B1,$93
    .byte $B4,$93,$B1,$8F,$01,$F1,$01,$D1,$16,$94,$68,$17,$07,$0C,$04,$00
    .byte $04,$00,$18,$40,$06,$0A,$08,$00,$09,$01,$80,$03,$76,$71,$8A,$6A
    .byte $65,$03,$96,$03,$76,$71,$8A,$6A,$65,$03,$96,$03,$76,$71,$8A,$6A
    .byte $65,$06,$64,$08,$01,$8A,$85,$87,$06,$0A,$08,$00,$67,$68,$8A,$83
    .byte $67,$68,$8A,$83,$67,$68,$8A,$83,$0E,$01,$95,$04,$04,$00,$06,$64
    .byte $08,$01,$9E,$03,$88,$8A,$86,$85,$83,$83,$85,$86,$85,$81,$83,$0E
    .byte $01,$95,$40,$8A,$8C,$8D,$8F,$8D,$8C,$8A,$8C,$8D,$8C,$88,$8A,$03
    .byte $76,$78,$79,$7B,$7D,$03,$68,$6A,$6C,$6D,$6F,$71,$74,$06,$0A,$08
    .byte $00,$09,$02,$6D,$6D,$6F,$6F,$71,$71,$6F,$6F,$6C,$6C,$6D,$6D,$04
    .byte $08,$04,$08,$6F,$6B,$66,$63,$03,$77,$72,$03,$6F,$6B,$66,$63,$03
    .byte $77,$72,$03,$6F,$6B,$66,$63,$03,$77,$72,$03,$6F,$6B,$66,$63,$03
    .byte $77,$72,$0E,$01,$95,$85,$13,$00,$95,$D7,$04,$08,$71,$6A,$65,$63
    .byte $03,$76,$6F,$03,$71,$6A,$65,$63,$03,$76,$6F,$03,$71,$6A,$65,$63
    .byte $03,$76,$6F,$03,$71,$6A,$65,$63,$03,$76,$6F,$0E,$01,$95,$AE,$0F
    .byte $01,$95,$83,$06,$64,$08,$01,$09,$01,$03,$8C,$AA,$88,$8C,$91,$6C
    .byte $65,$6C,$65,$6C,$65,$6A,$63,$6A,$63,$6A,$63,$01,$E9,$01,$C9,$16
    .byte $95,$02,$17,$06,$E6,$08,$01,$09,$02,$04,$00,$04,$00,$96,$99,$94
    .byte $96,$99,$94,$96,$99,$94,$96,$99,$94,$0E,$03,$95,$FF,$04,$00,$9B
    .byte $9B,$9B,$9B,$9B,$7B,$03,$6A,$83,$83,$83,$83,$83,$83,$0E,$01,$96
    .byte $11,$04,$00,$96,$96,$96,$96,$96,$76,$7D,$96,$96,$96,$96,$96,$96
    .byte $0E,$01,$96,$25,$04,$00,$94,$B4,$94,$B4,$94,$B4,$94,$B4,$0E,$01
    .byte $96,$38,$04,$00,$9B,$BB,$9B,$BB,$9B,$BB,$9B,$BB,$0E,$01,$96,$46
    .byte $04,$00,$94,$B4,$94,$B4,$94,$B4,$94,$B4,$0E,$01,$96,$54,$9D,$9D
    .byte $7D,$03,$6C,$83,$83,$83,$81,$81,$81,$03,$98,$98,$98,$02,$B1,$02
    .byte $B1,$02,$B1,$02,$B1,$16,$95,$FD,$17,$06,$46,$07,$0A,$08,$02,$04
    .byte $00,$04,$00,$02,$A3,$02,$AA,$02,$A3,$02,$A8,$0E,$03,$96,$85,$04
    .byte $00,$83,$AA,$83,$AA,$83,$AA,$83,$AA,$0E,$02,$96,$93,$83,$AA,$83
    .byte $AA,$83,$AA,$06,$FF,$66,$66,$66,$66,$66,$66,$04,$00,$06,$14,$02
    .byte $A3,$02,$A6,$02,$A3,$02,$AA,$0E,$06,$96,$AF,$02,$A3,$02,$A3,$02
    .byte $A3,$06,$FF,$6C,$6C,$6A,$6A,$68,$68,$16,$96,$83,$17,$00,$96,$DA
    .byte $97,$28,$97,$9A,$98,$0E,$0B,$01,$05,$02,$2E,$06,$C8,$07,$0C,$08
    .byte $01,$09,$01,$04,$00,$04,$00,$18,$40,$B9,$03,$A8,$A6,$AD,$AB,$B2
    .byte $B0,$AF,$AD,$AF,$AB,$AD,$12,$08,$97,$05,$A9,$AB,$C8,$0E,$01,$96
    .byte $E9,$E1,$06,$E6,$18,$C0,$E8,$CB,$CA,$C9,$D0,$CF,$CD,$E8,$CB,$CA
    .byte $D4,$B2,$B0,$D2,$B0,$AF,$D0,$AF,$AD,$AD,$AA,$CC,$01,$ED,$01,$ED
    .byte $16,$96,$E7,$17,$0B,$01,$06,$E6,$07,$0C,$08,$01,$09,$01,$18,$80
    .byte $04,$20,$04,$20,$8D,$90,$94,$99,$9C,$03,$88,$03,$97,$9B,$9E,$95
    .byte $99,$9C,$94,$97,$9B,$92,$95,$99,$90,$94,$97,$8F,$92,$95,$0E,$03
    .byte $97,$36,$04,$00,$BC,$BB,$BC,$B9,$B9,$03,$A8,$A6,$A1,$12,$08,$97
    .byte $6F,$A1,$A4,$A9,$AD,$C6,$C4,$0E,$01,$97,$56,$00,$A0,$01,$8D,$01
    .byte $8D,$88,$8D,$00,$AF,$AD,$00,$A0,$01,$8B,$01,$8B,$86,$8B,$00,$AD
    .byte $AB,$00,$A0,$01,$8A,$01,$8A,$87,$8A,$00,$AD,$AA,$C4,$A3,$A6,$C6
    .byte $C3,$E4,$16,$97,$34,$17,$0B,$01,$06,$E6,$08,$01,$09,$02,$04,$20
    .byte $04,$20,$99,$8D,$8D,$00,$B9,$0E,$0D,$97,$A4,$99,$6D,$6D,$8D,$99
    .byte $6D,$6D,$8D,$6D,$6D,$8D,$99,$6D,$6D,$8D,$8D,$8D,$8D,$8D,$90,$92
    .byte $92,$92,$92,$92,$92,$92,$94,$95,$95,$95,$95,$95,$95,$95,$95,$04
    .byte $00,$8D,$0E,$0E,$97,$D3,$90,$92,$92,$92,$92,$92,$92,$92,$94,$95
    .byte $95,$95,$95,$95,$95,$95,$95,$94,$94,$94,$94,$94,$94,$94,$94,$93
    .byte $93,$93,$93,$93,$93,$93,$93,$94,$94,$94,$94,$94
b08_dat_9800:
    .byte $94,$94,$94,$04,$00,$8D,$0E,$0F,$98,$03,$16,$97,$A2,$17,$07,$0A
    .byte $08,$02,$04,$00,$04,$00,$06,$14,$C3,$C8,$0E,$07,$98,$14,$04,$00
    .byte $06,$2D,$A3,$A6,$A3,$A8,$0E,$0B,$98,$1E,$16,$98,$12,$17,$00,$98
    .byte $37,$98,$F9,$99,$B8,$9A,$50,$05,$02,$AA,$06,$C8,$07,$0D,$08,$01
    .byte $04,$08,$09,$01,$04,$08,$88,$87,$83,$0E,$03,$98,$44,$88,$85,$8A
    .byte $8D,$04,$08,$AF,$A0,$80,$AD,$8C,$A0,$6C,$6D,$6C,$68,$85,$A8,$01
    .byte $8A,$01,$EA,$12,$08,$98,$70,$C0,$80,$85,$8A,$8D,$0E,$01,$98,$51
    .byte $E0,$04,$08,$91,$8A,$8A,$94,$8A,$8A,$93,$8A,$8A,$91,$8A,$94,$8A
    .byte $8A,$93,$8A,$0E,$01,$98,$71,$04,$08,$50,$0D,$F1,$01,$B1,$0D,$00
    .byte $02,$01,$71,$02,$AF,$AD,$0E,$02,$98,$87,$53,$01,$94,$02,$01,$74
    .byte $53,$01,$94,$02,$01,$74,$91,$94,$96,$09,$02,$8D,$04,$00,$A0,$03
    .byte $AA,$88,$AA,$01,$85,$01,$85,$85,$83,$81,$83,$85,$81,$01,$83,$12
    .byte $48,$98,$DB,$01,$83,$83,$81,$03,$98,$99,$9B,$96,$01,$98,$01,$98
    .byte $94,$B1,$9D,$03,$88,$8A,$8D,$0E,$01,$98,$AC,$01,$83,$83,$81,$03
    .byte $98,$99,$9B,$96,$01,$98,$01,$98,$94,$91,$96,$93,$8F,$01,$B1,$01
    .byte $D1,$80,$94,$80,$96,$16,$98,$40,$17,$06,$C8,$07,$0C,$08
b08_dat_98FE:
    .byte $01,$09,$01,$18,$C0,$04,$00,$60,$04,$08,$88,$87,$83,$0E,$04,$99
    .byte $06,$68,$04,$00,$9F,$9B,$04,$08,$88,$87,$83,$0F,$03,$99,$14,$85
    .byte $81,$12,$08,$99,$31,$04,$00,$9B,$96,$93,$0F,$04,$99,$23,$9B,$0E
    .byte $01,$99,$10,$04,$00,$9F,$9B,$96,$0E,$04,$99,$31,$9F,$04,$08,$8D
    .byte $A0,$91,$A0,$AF,$80,$8D,$80,$91,$A0,$AF,$0E,$01,$99,$3B,$8D,$8A
    .byte $85,$8C,$8A,$85,$8A,$8C,$88,$8D,$8C,$88,$85,$81,$03,$98,$94,$04
    .byte $08,$6A,$6D,$6A,$66,$0E,$03,$99,$5D,$AF,$AF,$8C,$8F,$91,$94,$04
    .byte $00,$A0,$03,$B1,$8F,$B1,$01,$8C,$01,$8C,$8C,$8A,$88,$8A,$8C,$88
    .byte $8A,$12,$08,$99,$99,$8A,$85,$81,$8A,$85,$81,$8A,$85,$88,$83,$03
    .byte $98,$03,$88,$8C,$8F,$91,$94,$0E,$01,$99,$6D,$8A,$8C,$8A,$88,$8A
    .byte $8C,$86,$01,$85,$01,$85,$03,$98,$94,$9B,$96,$93,$01,$B6,$01,$96
    .byte $96,$96,$96,$96,$BB,$9D,$16,$99,$03,$17,$06,$C8,$08,$00,$09,$03
    .byte $04,$00,$04,$00,$04,$00,$8A,$0F,$0C,$99,$C2,$6A,$94,$6A,$93,$0E
    .byte $03,$99,$C0,$04,$00,$8F,$0E,$0D,$99,$D1,$71,$02,$94,$04,$00,$8A
    .byte $8A,$8A,$8A,$04,$00,$8A,$6A,$8D,$6A,$8F,$0F,$02,$99,$E1,$0E,$01
    .byte $99,$DB,$04,$00,$92,$0E,$07,$99,$F0,$04,$00,$8D,$0E,$07
b08_dat_99FC:
    .byte $99,$F7,$04,$00,$8F,$0E,$07,$99,$FE,$85,$85,$85,$85,$A5,$A5,$04
    .byte $00,$04,$00,$8A,$0F,$06,$9A,$0D,$01,$8D,$04,$00,$8D,$0F,$06,$9A
    .byte $16,$01,$92,$12,$40,$9A,$39,$04,$00,$92,$0F,$06,$9A,$23,$01,$91
    .byte $04,$00,$91,$0F,$06,$9A,$2C,$01,$8A,$0E,$01,$9A,$0B,$01,$B2,$C0
    .byte $92,$01,$94,$01,$94,$91,$8D,$93,$8F,$8C,$B1,$A0,$B1,$91,$B1,$8A
    .byte $16,$99,$BE,$17,$06,$FF,$07,$0C,$08,$02,$04,$00,$04,$00,$83,$80
    .byte $88,$80,$83,$83,$88,$83,$12,$00,$9A,$74,$80,$83,$88,$83,$80,$83
    .byte $68,$60,$68,$68,$0E,$08,$9A,$58,$63,$63,$68,$63,$68,$68,$63,$68
    .byte $A8,$68,$60,$68,$60,$04,$00,$83,$80,$88,$80,$83,$83,$88,$83,$80
    .byte $83,$88,$83,$80,$83,$12,$00,$9A,$9B,$88,$80,$0E,$01,$9A,$81,$88
    .byte $68,$68,$83,$80,$88,$80,$83,$83,$88,$83,$80,$83,$88,$83,$80,$83
    .byte $88,$88,$E0,$A3,$02,$C0,$48,$02,$68,$88,$83,$88,$83,$80,$68,$68
    .byte $68,$68,$16,$9A,$56,$17,$00,$9A,$CB,$9B,$72,$9C,$79,$9D,$0F,$0A
    .byte $F9,$05,$01,$A7,$06,$64,$07,$0C,$08,$06,$09,$02,$18,$C0,$04,$00
    .byte $3E,$0D,$19,$01,$03,$28,$48,$68,$02,$01,$A8,$0D,$00,$02,$86,$01
    .byte $63,$01,$A3,$02,$86,$02,$85,$01,$81,$01,$C1,$C4,$02,$83
b08_dat_9AFA:
    .byte $01,$03,$77,$01,$B7,$99,$00,$77,$76,$74,$02,$00,$D2,$57,$0D,$23
    .byte $01,$59,$79,$01,$B9,$0D,$00,$9B,$BC,$BE,$02,$03,$A8,$8A,$AB,$00
    .byte $8A,$88,$86,$00,$01,$E8,$01,$E8,$04,$00,$5B,$0D,$32,$01,$5C,$7C
    .byte $01,$BC,$0D,$00,$01,$9B,$01,$DB,$0E,$01,$9B,$22,$5B,$0D,$32,$01
    .byte $5C,$7C,$02,$01,$BC,$0D,$00,$BB,$B7,$F9,$04,$00,$5E,$0D,$32,$01
    .byte $5F,$7F,$01,$BF,$0D,$00,$01,$9E,$01,$DE,$0E,$01,$9B,$44,$5E,$0D
    .byte $32,$01,$5F,$7F,$02,$01,$BF,$0D,$00,$BE,$BA,$BC,$03,$A9,$AE,$B3
    .byte $01,$F2,$01,$F2,$16,$9A,$DA,$17,$07,$0C,$04,$00,$18,$40,$09,$02
    .byte $06,$0A,$08,$00,$77,$77,$77,$76,$76,$76,$79,$79,$79,$77,$77,$77
    .byte $76,$76,$77,$77,$71,$71,$71,$6F,$6F,$6F,$72,$72,$72,$71,$71,$71
    .byte $6F,$6F,$71,$71,$06,$64,$08,$06,$68,$6A,$6B,$6D,$6F,$70,$72,$74
    .byte $54,$0D,$32,$01,$56,$02,$01,$96,$0D,$00,$B2,$06,$0A,$08,$00,$76
    .byte $76,$76,$74,$74,$74,$77,$77,$77,$76,$76,$76,$74,$74,$76,$76,$06
    .byte $64,$08,$06,$70,$77,$70,$06,$0A,$08,$00,$75,$80,$06,$64,$08,$06
    .byte $70,$77,$75,$74,$72,$74,$79,$77,$76,$79,$B7,$BB,$03,$A8,$00,$81
    .byte $03,$97,$96,$00,$D9,$D6,$F8,$04,$00,$06,$C8,$08,$06,$74
b08_dat_9BF8:
    .byte $79,$74,$79,$74,$79,$72,$77,$72,$77,$72,$77,$72,$77,$72,$77,$0E
    .byte $01,$9B,$F1,$74,$79,$74,$79,$74,$79,$74,$79,$72,$77,$72,$77,$6F
    .byte $72,$6F,$72,$D0,$DC,$04,$00,$77,$7C,$77,$7C,$77,$7C,$75,$7A,$75
    .byte $7A,$75,$7A,$75,$7A,$75,$7A,$0E,$01,$9C,$1D,$77,$7C,$77,$7C,$77
    .byte $7C,$77,$7C,$75,$7A,$75,$7A,$72,$77,$72,$77,$73,$73,$77,$77,$77
    .byte $77,$7C,$7C,$7C,$7C,$03,$69,$69,$69,$69,$6E,$6E,$6D,$6C,$6A,$06
    .byte $0A,$08,$00,$6D,$80,$06,$64,$08,$06,$6D,$6C,$6A,$06,$0A,$08,$00
    .byte $6D,$80,$06,$64,$08,$06,$6D,$6C,$6A,$6D,$08,$06,$EA,$16,$9B,$74
    .byte $17,$06,$C8,$08,$01,$09,$02,$04,$00,$04,$00,$74,$0E,$0F,$9C,$81
    .byte $04,$00,$79,$0E,$0D,$9C,$88,$7B,$7B,$04,$00,$7C,$0E,$07,$9C,$91
    .byte $04,$00,$77,$0E,$07,$9C,$98,$04,$00,$72,$0E,$0D,$9C,$9F,$74,$74
    .byte $04,$00,$75,$0E,$07,$9C,$A8,$7C,$7C,$7C,$7C,$7B,$7B,$7B,$7B,$03
    .byte $68,$68,$68,$68,$66,$66,$66,$66,$64,$64,$64,$64,$66,$66,$63,$63
    .byte $04,$00,$74,$0E,$1F,$9C,$C8,$04,$00,$79,$0E,$27,$9C,$CF,$04,$00
    .byte $04,$00,$74,$0E,$07,$9C,$D8,$04,$00,$75,$0E,$0D,$9C,$DF,$77,$77
    .byte $04,$00,$7C,$0E,$27,$9C,$E8,$04,$00,$7A,$0E,$07,$9C,$EF,$04,$00
    .byte $79,$0E,$07,$9C,$F6,$04,$00,$78,$0E,$07,$9C,$FD,$04,$00,$7B,$0E
    .byte $1F,$9D,$04,$16,$9C,$7F,$17,$06,$D2,$07,$0A,$08,$02,$04,$00,$04
    .byte $00,$83,$86,$63,$63,$86,$83,$66,$83,$63,$86,$0E,$07,$9D,$17,$04
    .byte $00,$83,$86,$83,$86,$83,$86,$83,$86,$0E,$08,$9D,$27,$83,$86,$83
    .byte $86,$83,$86,$63,$86,$66,$16,$9D,$15,$17,$00,$9D,$4B,$9D,$E4,$9E
    .byte $9E,$9F,$30,$0A,$FF,$05,$01,$99,$06,$64,$07,$0C,$08,$05,$09,$01
    .byte $04,$00,$04,$00,$04,$00,$18,$00,$76,$78,$79,$7B,$7D,$03,$6C,$CA
    .byte $68,$67,$88,$67,$65,$87,$65,$63,$C5,$0E,$01,$9D,$5C,$61,$63,$64
    .byte $66,$68,$6F,$CD,$6B,$6A,$13,$08,$9D,$97,$8B,$6A,$68,$8A,$68,$66
    .byte $C8,$8D,$6B,$69,$88,$86,$84,$63,$61,$A3,$E1,$0F,$01,$9D,$5A,$8B
    .byte $6A,$68,$8A,$68,$66,$01,$A8,$01,$48,$4D,$4F,$50,$52,$54,$55,$57
    .byte $09,$02,$8D,$6B,$69,$88,$86,$84,$63,$61,$A3,$E1,$18,$40,$09,$01
    .byte $61,$63,$64,$66,$68,$6F,$CD,$68,$6A,$6B,$6D,$6F,$71,$72,$76,$74
    .byte $72,$00,$74,$76,$74,$00,$72,$71,$00,$72,$74,$72,$00,$71,$6F,$00
    .byte $71,$72,$71,$00,$6F,$6D,$AF,$F1,$16,$9D,$58,$17,$06,$64,$07,$0C
    .byte $08,$05,$09,$01,$04,$00,$04,$00,$18,$00,$B6,$BD,$BB,$03,$AA,$85
    .byte $63,$61,$83,$03,$96,$B8,$B9,$0E,$01,$9D,$EE,$B9,$03,$A8,$A6,$AD
    .byte $88,$66,$64,$86,$81,$A3,$A4,$84,$64,$64,$84,$83,$A1,$03,$B8,$F4
    .byte $04,$08,$09,$02,$18,$C0,$6D,$6F,$6C,$6D,$6A,$6C,$68,$6A,$67,$68
    .byte $65,$67,$63,$65,$61,$63,$12,$08,$9E,$44,$65,$63,$61,$03,$78,$00
    .byte $76,$78,$76,$00,$74,$73,$B4,$B6,$0E,$01,$9E,$18,$65,$63,$61,$03
    .byte $78,$00,$76,$78,$76,$00,$74,$73,$D6,$03,$70,$72,$6F,$70,$6D,$6F
    .byte $6B,$6D,$6A,$6B,$68,$6A,$66,$68,$64,$66,$68,$66,$64,$63,$00,$61
    .byte $63,$61,$00,$03,$77,$76,$B7,$B9,$09,$01,$03,$90,$70,$6D,$8B,$89
    .byte $8D,$8A,$8D,$8C,$E1,$18,$40,$A0,$61,$63,$64,$66,$68,$6F,$02,$AD
    .byte $80,$68,$6A,$6B,$6D,$6F,$6B,$8D,$6B,$6A,$8B,$6A,$68,$8A,$68,$66
    .byte $A8,$EA,$16,$9D,$EC,$17,$06,$E6,$08,$01,$09,$02,$04,$00,$04,$00
    .byte $02,$B6,$96,$02,$B6,$96,$B9,$BB,$02,$B6,$96,$0E,$01,$9E,$A6,$02
    .byte $B9,$99,$02,$B9,$99,$BC,$BE,$02,$B9,$99,$03,$89,$68,$66,$84,$86
    .byte $A8,$03,$B4,$02,$B9,$99,$02,$B9,$99,$04,$00,$04,$00,$96,$76,$76
    .byte $0E,$03,$9E,$D3,$99,$79,$79,$9B,$7B,$7B,$96,$76,$76,$96,$76,$76
    .byte $0F,$01,$9E,$D1,$04,$00,$99,$79,$79,$0E,$03,$9E,$EC,$9C,$7C,$7C
    .byte $9E,$7E,$7E,$99,$79,$79,$99,$79,$79,$03,$89,$68,$66,$84,$66,$66
    .byte $88,$68,$68,$03,$94,$74,$74,$04,$00,$99,$79,$79,$0E,$03,$9F,$0F
    .byte $04,$00,$B9,$0E,$03,$9F,$18,$04,$00,$B4,$0E,$03,$9F,$1F,$B4,$B7
    .byte $B6,$B6,$B6,$B6,$16,$9E,$A4,$17,$06,$E6,$07,$0A,$08,$02,$04,$00
    .byte $04,$00,$45,$46,$60,$66,$66,$66,$60,$66,$60,$66,$66,$66,$60,$A0
    .byte $0E,$05,$9F,$38,$45,$46,$60,$66,$66,$66,$60,$66,$60,$45,$46,$02
    .byte $80,$45,$46,$02,$80,$45,$46,$60,$66,$66,$66,$60,$66,$60,$66,$66
    .byte $66,$60,$A0,$04,$00,$45,$46,$60,$66,$66,$66,$60,$66,$60,$66,$60
    .byte $66,$60,$66,$66,$66,$60,$0E,$05,$9F,$6B,$45,$46,$60,$66,$66,$66
    .byte $60,$66,$60,$45,$46,$02,$80,$45,$46,$02,$80,$45,$46,$60,$66,$66
    .byte $66,$60,$66,$60,$66,$60,$66,$60,$66,$66,$66,$60,$04,$00,$45,$46
    .byte $02,$80,$45,$46,$02,$80,$45,$46,$02,$80,$45,$46,$02,$80,$0E,$01
    .byte $9F,$A4,$45,$46,$02,$80,$45,$46,$45,$46,$45,$46,$45,$46,$45,$46
    .byte $60,$66,$66,$66,$60,$66,$60,$66,$60,$66,$60,$45,$46,$66,$66,$66
    .byte $16,$9F,$36,$17,$00,$9F,$E5,$A0,$2C,$A0,$A8,$A1,$3C,$05,$01,$99
    .byte $06,$C8,$07,$0C,$08,$01,$09,$01,$04,$00,$04,$00,$02,$DD,$03,$A8
    .byte $02,$CA,$60,$6A,$6C,$6D,$AF,$AD
