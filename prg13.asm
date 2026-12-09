; ========================================================================
; PRG bank 13 (8 KB)  file offset $1A010  runs at $A000-$BFFF
; ========================================================================
.segment "PRG13"

    .byte $01   ; operand bytes of the instruction at $9FFE (end of bank 12)
    bne b13_loc_A054
    inc $0106,x
    lda $0106,x
    cmp #$5A
    bcs b13_loc_A03D
    lda $0106,x
    and #$03
    beq b13_loc_A017
b13_loc_A014:
    jmp sub_DFEE
b13_loc_A017:
    lda #$10
    sta $30
    lda #$08
    sta $2F
    jsr sub_DF32
    lda $05
    bne b13_loc_A030
    lda $06
    cmp #$01
    beq b13_loc_A057
    cmp #$07
    beq b13_loc_A057
b13_loc_A030:
    lda #$3C
    sta $0116,x
    lda #$10
    sta $0136,x
    jmp sub_E2A4
b13_loc_A03D:
    inc $0640,x
    lda $0640,x
    cmp #$03
    beq $9FE3
    lda #$00
    sta $0106,x
    lda #$3C
    sta $0116,x
    jmp sub_E27B
b13_loc_A054:
    dec $0116,x
b13_loc_A057:
    rts
b13_dat_A058:
    .byte $80,$34,$80,$CC
b13_loc_A05C:
    lda $0440,x
    bmi b13_loc_A065
    lsr $0420,x
    rts
b13_loc_A065:
    lda $05E0,x
    bmi b13_loc_A095
    jsr sub_DEF7
    lsr $00
    beq b13_loc_A07B
    lda #$00
    sta $0126,x
    lda #$21
    jmp queue_sound
b13_loc_A07B:
    inc $0126,x
    lda $0126,x
    cmp #$3C
    bcc b13_loc_A094
    lda $0640,x
    cmp #$03
    bcs b13_loc_A098
    lda #$00
    sta $0126,x
    dec $0400,x
b13_loc_A094:
    rts
b13_loc_A095:
    jsr sub_E0E3
b13_loc_A098:
    lda #$08
    sta $0B
    jsr sub_E0CD
    lsr $0420,x
    lda #$07
    sta $07
b13_loc_A0A6:
    ldy #$6B
    jsr sub_DE8E
    bcs b13_loc_A0BB
    ldy $07
    ldx $00
    lda b13_dat_A0BC,y
    jsr sub_E3C1
    dec $07
    bpl b13_loc_A0A6
b13_loc_A0BB:
    rts
b13_dat_A0BC:
    .byte $02,$06,$00,$04,$01,$07,$03,$05,$BD,$20,$04,$29,$08,$F0,$19,$A9
    .byte $A0,$9D,$20,$04,$A9,$FF,$9D,$06,$01,$BC,$40,$06,$B9,$45,$A1,$9D
    .byte $16,$01,$B9,$48,$A1,$9D,$26,$01,$FE,$06,$01,$BD,$06,$01,$29,$07
    .byte $D0,$48,$BC,$16,$01,$B9,$4B,$A1,$A0,$6D,$20,$8E,$DE,$B0,$3B,$A9
    .byte $33,$20,$9C,$C1,$BC,$16,$01,$A6,$00,$B9,$4B,$A1,$9D,$C0,$05,$B9
    .byte $58,$A1,$9D,$80,$05,$4A,$A9,$80,$90,$02,$A9,$C0,$9D,$20,$04,$9D
    .byte $40,$04,$20,$BA,$DE,$A6,$4A,$FE,$16,$01,$BD,$16,$01,$DD,$26,$01
    .byte $D0,$08,$BC,$40,$06,$D0,$04,$5E,$20,$04,$60,$C0,$01,$D0,$03,$DE
    .byte $40,$06,$B9,$45,$A1,$9D,$16,$01,$60,$00,$00,$05,$05,$05,$0D,$10
    .byte $00,$F0,$00,$00,$10,$10,$F8,$F8,$10,$F8,$F0,$08,$00,$10,$00,$11
    .byte $00,$11,$20,$08,$19,$00,$18,$09,$10,$60
b13_loc_A166:
    lda $0420,x
    and #$08
    beq b13_loc_A180
    eor $0420,x
    sta $0420,x
    lda #$12
    sta $0640,x
    lda #$0A
    sta $0580,x
    jmp sub_DFEE
b13_loc_A180:
    dec $0640,x
    beq b13_loc_A188
    jmp sub_D451
b13_loc_A188:
    lsr $0420,x
    rts
b13_loc_A18C:
    rts
    .byte $BD,$20,$04,$29,$08,$F0,$01,$60,$BD,$40,$06,$0A,$0A,$A8,$30,$28
    .byte $FE,$06,$01,$BD,$06,$01,$29,$0F,$D0,$ED,$FE,$40,$06,$BD,$40,$06
    .byte $29,$03,$9D,$40,$06,$B9,$EB,$A1,$8D,$7D,$03,$B9,$EC,$A1,$8D,$7E
    .byte $03,$B9,$ED,$A1,$8D,$7F,$03,$60,$FE,$06,$01,$BD,$06,$01,$29,$1F
    .byte $D0,$C5,$FE,$40,$06,$B9,$EF,$A0,$8D,$7D,$03,$B9,$F0,$A0,$8D,$7E
    .byte $03,$B9,$F1,$A0,$60,$0F,$08,$0F,$0F,$0F,$17,$0F,$08,$0F,$26,$08
    .byte $17,$0F,$17,$26,$08,$0F,$08,$17,$26,$0F,$17,$26,$08
b13_loc_A1FA:
    lda #$83
    sta $0420,x
    lda $05E0,x
    bpl b13_loc_A209
b13_loc_A204:
    lda #$76
    jmp sub_E224
b13_loc_A209:
    jsr sub_E27B
    lda $0460,x
    cmp #$02
    bcs b13_loc_A214
    rts
b13_loc_A214:
    cmp #$06
    bcs b13_loc_A21B
    jmp sub_DEF7
b13_loc_A21B:
    inc $0400,x
    lda $0440,x
    bpl b13_loc_A24A
    lda #$75
    jsr sub_E224
b13_loc_A228:
    lda $05E0,x
    bmi b13_loc_A204
    lda $0460,x
    beq b13_loc_A237
    cmp #$03
    bcs b13_loc_A23F
    rts
b13_loc_A237:
    lda #$5A
    sta $0106,x
    jmp sub_DEF7
b13_loc_A23F:
    lda #$A3
    sta $0420,x
    dec $0106,x
    beq b13_loc_A24A
    rts
b13_loc_A24A:
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda $04C0
    sta $04C0,x
    lda $04E0
    sta $04E0,x
    lda #$30
    ldy $0540
    bne b13_loc_A270
    ldy $0520,x
    bmi b13_loc_A270
    lda #$D0
b13_loc_A270:
    sta $05C0,x
    lda #$40
    sta $0580,x
    lsr $B0
    bcs b13_loc_A281
    lda #$E3
    sta $0420,x
b13_loc_A281:
    jsr sub_DEBA
    lda #$72
    jmp sub_E224
b13_loc_A289:
    lda $0440,x
    bmi b13_loc_A293
    lda #$73
    jmp sub_E224
b13_loc_A293:
    jsr sub_E272
    lda $0116,x
    inc $0116,x
    and #$0F
    beq b13_loc_A2BA
    jsr sub_DEF1
    lsr $00
    beq b13_loc_A2AC
    lda #$76
    jmp sub_E224
b13_loc_A2AC:
    inc $0106,x
    beq b13_loc_A2B2
    rts
b13_loc_A2B2:
    jsr sub_E27B
    lda #$75
    jmp sub_E224
b13_loc_A2BA:
    lda #$00
    sta $00
    ldy #$40
    lda $0136,x
    bpl b13_loc_A2C9
    dec $00
    ldy #$C0
b13_loc_A2C9:
    tya
    clc
    adc $04C0
    sta $0A
    lda $04E0
    adc $00
    sta $0B
    lda $0520
    sbc #$30
    sta $08
    lda $0540
    sbc #$00
    sta $09
    bmi b13_loc_A2EC
    jsr sub_E10A
    bpl b13_loc_A2EF
b13_loc_A2EC:
    jsr sub_E0F6
b13_loc_A2EF:
    ora #$18
    jmp sub_E3C1
b13_loc_A2F4:
    jsr sub_DEF7
    lda $05E0,x
    bpl b13_loc_A301
    lda #$76
    jmp sub_E224
b13_loc_A301:
    lda $0460,x
    cmp #$08
    beq b13_loc_A32F
    cmp #$05
    bne b13_loc_A32E
    lda $0480,x
    bne b13_loc_A32E
    lda #$6C
    ldy #$02
    jsr sub_E251
    bne b13_loc_A32E
    ldy #$77
    jsr sub_DE8E
    bcs b13_loc_A32E
    ldy $00
    lda $0420,x
    and #$40
    ora $0420,y
    sta $0420,y
b13_loc_A32E:
    rts
b13_loc_A32F:
    lda $0420,x
    asl a
    sta $0136,x
    lda #$00
    sta $0116,x
    lda #$73
    lsr $B0
    bcs b13_loc_A343
    lda #$74
b13_loc_A343:
    jmp sub_E224
    .byte $BD,$20,$04,$29,$08,$F0,$0A,$DE,$06,$01,$D0,$0D,$A9,$72,$4C,$24
    .byte $E2,$20,$F7,$DE,$BD,$60,$04,$D0,$01,$60,$BD,$E0,$05,$30,$17,$BD
    .byte $20,$04,$0A,$9D,$36,$01,$A9,$00,$9D,$16,$01,$A9,$73,$46,$B0,$B0
    .byte $02,$A9,$74,$4C,$24,$E2,$20,$E3,$E0,$A0,$0F,$B9,$10,$04,$38,$E9
    .byte $77,$C9,$02,$B0,$03,$99,$30,$04,$88,$10,$F0,$A9,$00,$4C,$6F,$E3
b13_loc_A396:
    lda $0420,x
    and #$08
    beq b13_loc_A3C0
    eor $0420,x
    sta $0420,x
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda #$20
    sta $0B
    jsr sub_E0CD
    lda #$26
    sta $0580,x
    lda #$03
    sta $0640,x
b13_loc_A3C0:
    dec $0106,x
    bpl b13_loc_A3DA
    ldy #$78
    jsr sub_DE8E
    jsr sub_DFEE
    lda #$28
    sta $0106,x
    dec $0640,x
    bpl b13_loc_A3DA
    lsr $0420,x
b13_loc_A3DA:
    rts
b13_loc_A3DB:
    lda $0420,x
    and #$08
    beq b13_loc_A3ED
    lda #$B1
    sta $0420,x
    lda #$FC
    sta $05C0,x
b13_loc_A3EC:
    rts
b13_loc_A3ED:
    lda $0440,x
    bpl b13_loc_A420
    lda $0640,x
    bne b13_loc_A412
    lda #$08
    sta $2F
    lda #$14
    sta $30
    jsr sub_DF2A
    lda $06
    bne b13_loc_A407
    rts
b13_loc_A407:
    lda $0420,x
    and #$D7
    sta $0420,x
    inc $0640,x
b13_loc_A412:
    lda $0460,x
    cmp #$02
    bcc b13_loc_A3EC
    cmp #$0B
    beq b13_loc_A3EC
    jmp sub_D451
b13_loc_A420:
    lsr $0420,x
    rts
b13_loc_A424:
    lda $0440,x
    and #$CF
    sta $0440,x
    lda #$50
    sta $0560,x
    lda #$00
    sta $0580,x
    jmp sub_DFEE
b13_loc_A439:
    lda $0420,x
    and #$08
    beq b13_loc_A44A
    lda #$A0
    sta $0420,x
    lda #$04
    sta $0136,x
b13_loc_A44A:
    jsr b13_sub_A487
    bcs b13_loc_A469
    lda $0420,x
    bmi b13_loc_A468
    ldy #$0F
b13_loc_A456:
    sec
    lda $0410,y
    sbc #$B0
    cmp #$05
    bcs b13_loc_A465
    lda #$79
    sta $0410,y
b13_loc_A465:
    dey
    bpl b13_loc_A456
b13_loc_A468:
    rts
b13_loc_A469:
    lda #$B0
    ldy #$05
    jsr sub_E251
    lda planet
    cmp stage_in_planet
    bne b13_loc_A47B
    lda $00
    beq b13_loc_A47F
    rts
b13_loc_A47B:
    lsr $00
    bne b13_loc_A468
b13_loc_A47F:
    jsr sub_E37C
    ldy #$B0
    jmp sub_DE62

b13_sub_A487:
    jsr sub_E2D9
    bcc b13_loc_A490
    lsr $0420,x
    rts
b13_loc_A490:
    inc $0106,x
    lda $0106,x
    and #$7F
    beq b13_loc_A49C
    clc
    rts
b13_loc_A49C:
    sec
    rts
b13_loc_A49E:
    jsr b13_sub_A487
    bcs b13_loc_A4BD
    lda $0420,x
    bmi b13_loc_A4BC
    ldy #$0F
b13_loc_A4AA:
    sec
    lda $0410,y
    sbc #$BA
    cmp #$04
    bcs b13_loc_A4B9
    lda #$79
    sta $0410,y
b13_loc_A4B9:
    dey
    bpl b13_loc_A4AA
b13_loc_A4BC:
    rts
b13_loc_A4BD:
    lda #$BA
    ldy #$04
    jsr sub_E251
    lsr a
    bne b13_loc_A4BC
    jsr sub_E37C
    ldy #$BC
    jmp sub_DE62
b13_loc_A4CF:
    lda planet
    cmp #$05
    bne b13_loc_A4D8
    lsr $0420,x
b13_loc_A4D8:
    rts
b13_loc_A4D9:
    lda $0420,x
    and #$08
    beq b13_loc_A524
    lda #$83
    sta $0420,x
    jsr sub_E0F6
    sta $0116,x
b13_loc_A4EB:
    lda #$00
    sta $0640,x
    lda #$14
    sta $0106,x
b13_loc_A4F5:
    lda $0116,x
    and #$07
    sta $0116,x
    tay
    lda b13_dat_A59A,y
    sta $0400,x
    tya
    ora #$10
    tay
    jsr sub_E3C1
    lda $0116,x
    and #$03
    beq b13_loc_A523
    lda $0420,x
    and #$40
    sta $00
    lda $0440,x
    and #$BF
    ora $00
    sta $0440,x
b13_loc_A523:
    rts
b13_loc_A524:
    lda $0440,x
    bmi b13_loc_A52D
    lsr $0420,x
    rts
b13_loc_A52D:
    jsr sub_DEF7
    lsr $00
    bcs b13_loc_A541
    lda $05E0,x
    bpl b13_loc_A546
    lda #$B0
    sta $0400,x
    jsr sub_E0E3
b13_loc_A541:
    lda #$79
    jmp sub_E224
b13_loc_A546:
    ldy $0640,x
    bne b13_loc_A577
    dec $0106,x
    beq b13_loc_A55F
    jsr sub_DEBA
    lda $0460,x
    lsr a
    bne b13_loc_A55E
    lda #$02
    sta $0460,x
b13_loc_A55E:
    rts
b13_loc_A55F:
    inc $0640,x
    jsr sub_E0F6
    sec
    sbc $0116,x
    beq b13_loc_A55E
    and #$04
    bne b13_loc_A573
    inc $0116,x
    rts
b13_loc_A573:
    dec $0116,x
    rts
b13_loc_A577:
    jsr b13_sub_A58E
    inc $0106,x
    lda $0106,x
    cmp #$28
    beq b13_loc_A58B
    cmp #$10
    bne b13_loc_A55E
    jmp b13_loc_A4F5
b13_loc_A58B:
    jmp b13_loc_A4EB

b13_sub_A58E:
    lda $0460,x
    lsr a
    beq b13_loc_A599
    lda #$00
    sta $0460,x
b13_loc_A599:
    rts
b13_dat_A59A:
    .byte $B0,$B1,$B2,$B3,$B4,$B3,$B2,$B1
b13_loc_A5A2:
    jsr sub_DEC1
    lda $0420,x
    and #$08
    beq b13_loc_A5D1
    jsr sub_DEF7
    lda #$80
    sta $05A0,x
    lda #$FF
    sta $05C0,x
    lda $0440,x
    bpl b13_loc_A5D0
    lda $0620,x
    cmp #$20
    bcc b13_loc_A5D0
    lda #$87
    sta $0420,x
    inc $0116,x
    inc $0126,x
b13_loc_A5D0:
    rts
b13_loc_A5D1:
    jsr b13_sub_A690
    lda $05E0,x
    bpl b13_loc_A5E1
    jsr sub_E0E3
    lda #$01
    jmp sub_E36F
b13_loc_A5E1:
    lda $0460,x
    cmp #$1E
    bcc b13_loc_A625
    cmp #$21
    beq b13_loc_A5F5
    cmp #$22
    bcs b13_loc_A625
    ldy #$00
    jmp sub_D34C
b13_loc_A5F5:
    lda $0480,x
    bne b13_loc_A624
    lda #$1A
    sta $0B
    jsr sub_E0AA
    ldy #$B6
    jsr sub_DE8E
    bcs b13_loc_A61D
    ldy $00
    lda #$8B
    sta $0420,y
    ldy #$B6
    jsr sub_DE8E
    bcs b13_loc_A61D
    ldy $00
    lda #$CB
    sta $0420,y
b13_loc_A61D:
    lda #$1A
    sta $0B
    jsr sub_E0CD
b13_loc_A624:
    rts
b13_loc_A625:
    lda $0136,x
    beq b13_loc_A64C
    dec $0136,x
    lda #$32
    sta $0116,x
    sta $0126,x
    lda $B0
    and #$03
    sec
    sbc #$02
    and #$07
    cmp #$02
    bne b13_loc_A644
    lda #$00
b13_loc_A644:
    sta $0640,x
    ora #$08
    jmp sub_E3C1
b13_loc_A64C:
    jsr sub_F6F7
    lda $0640,x
    ora #$08
    jsr sub_E3C1
    ldy $0620,x
    lda $05C0,x
    bmi b13_loc_A665
    cpy #$04
    bcc b13_loc_A66C
    bcs b13_loc_A674
b13_loc_A665:
    cpy #$68
    bcc b13_loc_A674
    inc $0136,x
b13_loc_A66C:
    lda #$00
    sta $05A0,x
    sta $05C0,x
b13_loc_A674:
    ldy $0600,x
    lda $0420,x
    asl a
    bpl b13_loc_A683
    cpy #$18
    bcc b13_loc_A687
    bcs b13_loc_A68F
b13_loc_A683:
    cpy #$D8
    bcc b13_loc_A68F
b13_loc_A687:
    lda #$00
    sta $0560,x
    sta $0580,x
b13_loc_A68F:
    rts

b13_sub_A690:
    lda $0420,x
    pha
    lda $0460,x
    cmp #$14
    bcc b13_loc_A6B9
    lda #$83
    sta $0420,x
    lda #$15
    sta $0146,x
    lda $0620,x
    pha
    adc #$05
    sta $0620,x
    jsr sub_DEF7
    pla
    sta $0620,x
    lda #$16
    bne b13_loc_A6BB
b13_loc_A6B9:
    lda #$14
b13_loc_A6BB:
    sta $0146,x
    pla
    ora #$07
    sta $0420,x
    jmp sub_DEF7
b13_loc_A6C7:
    lda $0420,x
    and #$08
    beq b13_loc_A6E5
    eor $0420,x
    sta $0420,x
    ldy #$03
    asl a
    bpl b13_loc_A6DB
    ldy #$05
b13_loc_A6DB:
    tya
    jsr sub_E3C1
    lda #$1E
    sta $0640,x
b13_loc_A6E4:
    rts
b13_loc_A6E5:
    jsr sub_DEEB
    lda $0440,x
    bpl b13_loc_A703
    lda $05E0,x
    bmi b13_loc_A700
    lda $0640,x
    beq b13_loc_A707
    dec $0640,x
    lda #$00
    sta $0480,x
    rts
b13_loc_A700:
    jsr sub_E0E3
b13_loc_A703:
    lsr $0420,x
    rts
b13_loc_A707:
    tay
    jsr sub_D34C
    lda $0460,x
    cmp #$07
    bne b13_loc_A6E4
    jsr sub_E1BD
    ldy #$01
    lda $09
    bpl b13_loc_A71D
    ldy #$05
b13_loc_A71D:
    sty $03
    lsr $0420,x
    jsr b13_sub_A725

b13_sub_A725:
    ldy #$B7
    jsr sub_DE8E
    bcs b13_loc_A739
    lda $03
    adc #$02
    and #$07
    sta $03
    ldx $00
    jsr sub_E3C1
b13_loc_A739:
    rts
b13_loc_A73A:
    ldy $05E0,x
    bpl b13_loc_A752
    lda $0440,x
    and #$C0
    sta $0440,x
    lda #$06
    cmp $0460,x
    bcc b13_loc_A751
    sta $0460,x
b13_loc_A751:
    rts
b13_loc_A752:
    lda $0460,x
    beq b13_loc_A772
    ldy $0440,x
    bmi b13_loc_A75F
    lsr $0420,x
b13_loc_A75F:
    ldy $0620,x
    cpy #$A0
    bcc b13_loc_A769
    ror $05E0,x
b13_loc_A769:
    cmp #$05
    bcc b13_loc_A772
    lda #$02
    sta $0460,x
b13_loc_A772:
    jsr sub_D451
    jsr sub_D545
    bcc b13_loc_A77D
    jmp sub_E0E3
b13_loc_A77D:
    jmp sub_DEBA
b13_loc_A780:
    lda $0420,x
    and #$08
    beq b13_loc_A7B4
    lda #$00
    sta $0460,x
    ldy $0440,x
    bpl b13_loc_A800
    ldy #$91
    jsr sub_D333
    ldx $4A
    lda #$83
    sta $0420,x
    lda #$3C
    sta $0106,x
    ldy #$10
    jsr sub_D34C
    lda $04C0,x
    lsr a
    bcc b13_loc_A800
    asl a
    sta $04C0,x
    jmp sub_E293
b13_loc_A7B4:
    lda $05E0,x
    bpl b13_loc_A7BC
    jmp b13_loc_A858
b13_loc_A7BC:
    lda $0440,x
    bmi b13_loc_A7C5
    lsr $0420,x
    rts
b13_loc_A7C5:
    jsr sub_DEF7
    lsr $00
    bcc b13_loc_A7D1
    lda #$3C
    sta $0106,x
b13_loc_A7D1:
    ldy $0640,x
    bne b13_loc_A818
    lda $0106,x
    beq b13_loc_A7E5
    dec $0106,x
b13_loc_A7DE:
    lda #$00
    sta $0480,x
    beq b13_loc_A800
b13_loc_A7E5:
    jsr b13_sub_A88C
    bcc b13_loc_A7DE
    lda $0116,x
    bne b13_loc_A801
    lda $0A
    jsr sub_E31A
    cmp #$10
    bcc b13_loc_A801
    inc $0640,x
    lda #$00
    sta $0460,x
b13_loc_A800:
    rts
b13_loc_A801:
    lda $0116,x
    beq b13_loc_A809
    dec $0116,x
b13_loc_A809:
    lda $0460,x
    cmp #$03
    bcc b13_loc_A815
    lda #$00
    sta $0460,x
b13_loc_A815:
    jmp sub_E02F
b13_loc_A818:
    lda $0480,x
    bne b13_loc_A800
    lda $0460,x
    cmp #$03
    bcc b13_loc_A800
    pha
    tay
    lda $A84E,y
    sta $0580,x
    bne b13_loc_A836
    lda $0440,x
    eor #$40
    sta $0440,x
b13_loc_A836:
    jsr sub_DFEE
    pla
    cmp #$09
    bcc b13_loc_A800
    lda #$00
    sta $0640,x
    lda #$3C
    sta $0116,x
    lda $0420,x
    eor #$40
    sta $0420,x
    rts
    .byte $02,$08,$04,$00,$04,$08,$02
b13_loc_A858:
    lda #$02
    sta $02
    lda $0420,x
    and #$40
    sta $03
b13_loc_A863:
    ldy #$B9
    jsr sub_DE8E
    bcs b13_loc_A881
    ldx $00
    lda $02
    sta $0460,x
    tay
    lda $0420,x
    ora $03
    eor b13_dat_A889,y
    sta $0420,x
    dec $02
    bpl b13_loc_A863
b13_loc_A881:
    ldx $4A
    lsr $0420,x
    jmp sub_E0E3
b13_dat_A889:
    .byte $00,$40,$40

b13_sub_A88C:
    lda #$08
    sta $0E
    lda #$28
    sta $0F
    jsr sub_E324
    bcc b13_loc_A8A2
    jsr sub_E1BD
    sec
    lda $09
    beq b13_loc_A8A2
    clc
b13_loc_A8A2:
    rts
    .byte $BD,$20,$04,$29,$08,$F0,$1C,$5D,$20,$04,$9D,$20,$04,$BC,$60,$04
    .byte $B9,$D7,$A8,$9D,$60,$05,$B9,$DA,$A8,$9D,$A0,$05,$B9,$DD,$A8,$9D
    .byte $C0,$05,$60,$A9,$00,$9D,$80,$04,$20,$BA,$DE,$BD,$40,$04,$30,$03
    .byte $5E,$20,$04,$60,$DE,$DE,$36,$9D,$9D,$60,$02,$02,$03
b13_loc_A8E0:
    lda $0420,x
    and #$08
    beq b13_loc_A8FA
    lda #$C3
    sta $0420,x
    jsr sub_E0F6
    sta $0640,x
    inc $0116,x
    inc $0126,x
    bne b13_loc_A906
b13_loc_A8FA:
    jsr sub_E2CA
    bcc b13_loc_A903
    lsr $0420,x
    rts
b13_loc_A903:
    jsr sub_F6F7
b13_loc_A906:
    lda $0640,x
    ora #$08
    jsr sub_E3C1
    jsr sub_E272
    jsr sub_DEF1
    lsr $00
    bcs b13_loc_A925
    lda $05E0,x
    bpl b13_loc_A92A
b13_loc_A91D:
    lda #$BC
    sta $0400,x
    jsr sub_E0E3
b13_loc_A925:
    lda #$79
    jmp sub_E224
b13_loc_A92A:
    lda $0460,x
    ora $0480,x
    bne b13_loc_A95A
    sta $0E
    lda #$0A
    sta $0C
    sta $0D
    lda #$F0
    sta $0F
    jsr sub_E32A
    bcc b13_loc_A95A
    inc $0136,x
    lda $0136,x
    cmp #$03
    bcc b13_loc_A95A
    lda #$00
    sta $0136,x
    jsr sub_E27B
    lda #$BD
    jmp sub_E224
b13_loc_A95A:
    rts
b13_loc_A95B:
    jsr sub_DEF7
    lsr $00
    bcs b13_loc_A925
    lda $05E0,x
    bmi b13_loc_A91D
    lda $0460,x
    cmp #$0B
    bne b13_loc_A998
    lda $0480,x
    bne b13_loc_A997
    ldy #$BE
    jsr sub_DE8E
    bcs b13_loc_A997
    lda $0420,x
    and #$40
    ldx $00
    sta $0440,x
    ora $0420,x
    sta $0420,x
    lda #$08
    sta $0580,x
    lda #$0B
    sta $05C0,x
    jmp sub_DEBA
b13_loc_A997:
    rts
b13_loc_A998:
    lda $0460,x
    cmp #$14
    bne b13_loc_A997
    lda #$BC
    jmp sub_E224
b13_loc_A9A4:
    lda $0420,x
    and #$08
    beq b13_loc_A9B7
    eor $0420,x
    sta $0420,x
    lda #$02
    sta $0580,x
b13_loc_A9B6:
    rts
b13_loc_A9B7:
    lda $0440,x
    bmi b13_loc_A9C0
    lsr $0420,x
    rts
b13_loc_A9C0:
    lda $0460,x
    cmp #$03
    bcc b13_loc_A9B6
    lda #$00
    sta $0480,x
    jsr sub_DFEE
    jmp sub_D451
b13_loc_A9D2:
    lda $0420,x
    and #$08
    beq b13_loc_A9F8
    lda $0440,x
    bpl b13_loc_A9F7
    lda #$D3
    sta $0420,x
    and #$C0
    sta $0440,x
    ldy #$C0
    lda planet
    bne b13_loc_A9F4
    ldy #$8A
    cmp #$02
    beq b13_loc_A9F7
b13_loc_A9F4:
    jmp sub_D333
b13_loc_A9F7:
    rts
b13_loc_A9F8:
    jsr sub_DEF7
    lda $0640,x
    bne b13_loc_AA21
    sta $0480,x
    lda $00
    bne b13_loc_AA14
    jsr sub_E1E4
    lda $0B
    bpl b13_loc_A9F7
    lda $0A
    cmp #$A0
    bcc b13_loc_A9F7
b13_loc_AA14:
    lda #$D7
    sta $0420,x
    inc $0640,x
    ldy #$1E
    jmp sub_D34C
b13_loc_AA21:
    lda $0460,x
    cmp #$04
    bcc b13_loc_A9F7
    cmp #$07
    bcc b13_loc_AA31
    lda #$04
    sta $0460,x
b13_loc_AA31:
    lda $0440,x
    bpl b13_loc_AA4A
    lda $0106,x
    cmp #$28
    bcs b13_loc_AA41
    inc $0106,x
    rts
b13_loc_AA41:
    lda #$0A
    sta $2F
    sta $30
    jmp sub_DF2A
b13_loc_AA4A:
    lsr $0420,x
    rts
b13_loc_AA4E:
    inc $0640,x
    lda $0640,x
    and #$7F
    bne b13_loc_AA87
    lda #$C5
    ldy #$02
    jsr sub_E251
    lsr a
    bne b13_loc_AA87
    inc $0136,x
    lda $0136,x
    and #$03
    sta $00
    jsr sub_EFB8
    ldy #$00
    lda $0540
    beq b13_loc_AA7B
    lsr $B0
    bcc b13_loc_AA7B
    iny
b13_loc_AA7B:
    lda b13_dat_AA88,y
    sta $08
    sty $09
    ldy #$C5
    jmp sub_DE62
b13_loc_AA87:
    rts
b13_dat_AA88:
    .byte $00,$D0
b13_loc_AA8A:
    lda $0420,x
    and #$08
    beq b13_loc_AABC
    lda #$93
    sta $0420,x
    jsr sub_E27B
    lda $0540,x
    bne b13_loc_AAAC
    jsr sub_E2A4
    lda #$04
    sta $0460,x
    lda #$02
    sta $0640,x
    rts
b13_loc_AAAC:
    ldy #$26
    jsr sub_D34C
    lda #$00
    sta $0560,x
    lda #$03
    sta $0640,x
    rts
b13_loc_AABC:
    lda $0540,x
    lsr a
    beq b13_loc_AAC6
b13_loc_AAC2:
    lsr $0420,x
    rts
b13_loc_AAC6:
    jsr sub_DEF7
    lda $05E0,x
    bpl b13_loc_AAD2
    inc $0400,x
    rts
b13_loc_AAD2:
    ldy $0640,x
    bne b13_loc_AB23
    lda $0440,x
    bpl b13_loc_AAC2
    lda $0460,x
    cmp #$02
    beq b13_loc_AAE4
    rts
b13_loc_AAE4:
    inc $0116,x
    lda $0116,x
    cmp #$03
    beq b13_loc_AB09
    cmp #$07
    beq b13_loc_AB09
    cmp #$09
    beq b13_loc_AB11
    inc $0640,x
    ldy #$38
    jsr sub_D34C
    jsr sub_E27B
    lsr $B0
    bcc b13_loc_AB08
    jsr sub_E2AC
b13_loc_AB08:
    rts
b13_loc_AB09:
    jsr sub_E27B
    lda #$C6
    jmp sub_E224
b13_loc_AB11:
    jsr sub_E27B
    lda #$04
    sta $0640,x
    lda #$03
    sta $0460,x
    ldy #$20
    jmp sub_D34C
b13_loc_AB23:
    dey
    bne b13_loc_AB57
    lda #$03
    sta $0460,x
    lda $05C0,x
    bmi b13_loc_AB33
    jmp sub_DEBA
b13_loc_AB33:
    lda $0540,x
    beq b13_loc_AB40
    lda $0520,x
    bpl b13_loc_AB40
    jmp b13_loc_ABE9
b13_loc_AB40:
    lda #$08
    sta $2F
    asl a
    sta $30
    jsr sub_DF2A
    lda $06
    beq b13_loc_AB56
    lda #$00
    sta $0460,x
    sta $0640,x
b13_loc_AB56:
    rts
b13_loc_AB57:
    dey
    bne b13_loc_ABA8
    jsr sub_E02F
    lda $0520,x
    cmp #$60
    bcs b13_loc_AB81
    ldy stage_in_planet
    cmp #$05
    beq b13_loc_AB7B
    cmp #$4C
    bcc b13_loc_AB7B
    lda $0106,x
    bne b13_loc_AB7B
    ldy #$7F
    jsr sub_DE8E
    inc $0106,x
b13_loc_AB7B:
    lda #$00
    sta $0480,x
    rts
b13_loc_AB81:
    lda #$FE
    sta $05A0,x
    sta $05C0,x
    lda $0460,x
    cmp #$08
    bne b13_loc_AB96
    lda #$01
    sta $0640,x
    rts
b13_loc_AB96:
    cmp #$06
    bne b13_loc_ABA7
    lda $0480,x
    bne b13_loc_ABA7
    lda $0440,x
    eor #$40
    sta $0440,x
b13_loc_ABA7:
    rts
b13_loc_ABA8:
    dey
    bne b13_loc_ABE9
    lda $05C0,x
    bmi b13_loc_ABCD
    ldy $0136,x
    bne b13_loc_ABCA
    ldy $0540,x
    dey
    bne b13_loc_ABCA
    lda $0520,x
    cmp #$A8
    bcs b13_loc_ABCA
    inc $0136,x
    ldy #$7F
    jsr sub_DE8E
b13_loc_ABCA:
    jmp sub_E02F
b13_loc_ABCD:
    lda $0520,x
    bmi b13_loc_ABE9
    lda #$08
    sta $2F
    asl a
    sta $30
    jsr sub_DF2A
    lda $06
    beq b13_loc_ABE8
    lda #$00
    sta $0460,x
    sta $0640,x
b13_loc_ABE8:
    rts
b13_loc_ABE9:
    lda #$03
    sta $0460,x
    jsr b13_sub_ACAD
    jmp sub_DEBA
b13_loc_ABF4:
    lda $05E0,x
    bmi b13_loc_AC23
    jsr sub_DEF7
    lda $0460,x
    cmp #$07
    beq b13_loc_AC1E
    cmp #$03
    bne b13_loc_AC3F
    lda $0480,x
    bne b13_loc_AC3F
    ldy #$C7
    jsr sub_DE8E
    bcs b13_loc_AC3F
    ldy $00
    lda $0420,x
    ora #$A9
    sta $0420,y
    rts
b13_loc_AC1E:
    lda #$C5
    jmp sub_E224
b13_loc_AC23:
    lda $0440,x
    and #$CF
    sta $0440,x
    lda #$08
    cmp $0460,x
    bcc b13_loc_AC35
    sta $0460,x
b13_loc_AC35:
    lda $0460,x
    cmp #$0C
    bne b13_loc_AC3F
    jmp sub_E0E3
b13_loc_AC3F:
    rts
b13_loc_AC40:
    lda $0420,x
    and #$08
    beq b13_loc_AC5A
    eor $0420,x
    sta $0420,x
    lda #$12
    sta $0640,x
    lda #$18
    sta $0580,x
    jmp sub_DFEE
b13_loc_AC5A:
    dec $0640,x
    beq b13_loc_AC62
    jmp sub_D451
b13_loc_AC62:
    lsr $0420,x
    rts
    .byte $BD,$36,$01,$D0,$33,$BD,$20,$04,$29,$08,$F0,$1C,$BD,$40,$04,$10
    .byte $26,$85,$0D,$85,$0F,$A9,$00,$85,$0C,$85,$0E,$9D,$60,$04,$20,$2A
    .byte $E3,$90,$14,$A9,$81,$9D,$20,$04,$BD,$60,$04,$C9,$07,$90,$08,$A9
    .byte $88,$9D,$20,$04,$FE,$36,$01,$60,$BD,$20,$04,$09,$01,$9D,$20,$04
    .byte $20,$51,$D4,$4C,$C4,$A0,$60

b13_sub_ACAD:
    lda $0136,x
    beq b13_loc_ACC7
    ldy $0540,x
    dey
    bne b13_loc_ACC7
    lda $0520,x
    cmp #$A0
    bcc b13_loc_ACC7
    dec $0136,x
    ldy #$7F
    jmp sub_DE8E
b13_loc_ACC7:
    rts
    .byte $A5,$A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$8F,$91
    .byte $4C,$FC,$FC,$A5,$A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0
    .byte $20,$92,$91,$4C,$FC,$FC,$A5,$A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0
    .byte $20,$00,$C0,$20,$95,$91,$4C,$FC,$FC,$A5,$A0,$48,$A5,$A1,$48,$A9
    .byte $04,$85,$A0,$20,$00,$C0,$20,$98,$91,$4C,$FC,$FC
b13_loc_AD14:
    jsr sub_E2CA
    bcc b13_loc_AD22
    lsr $0420,x
    lda #$00
    sta $0156,x
    rts
b13_loc_AD22:
    lda $0420,x
    and #$F7
    sta $0420,x
    lda $0640,x
    bne b13_loc_AD44
    ldy $0460,x
    lda b13_dat_ADD0,y
    pha
    and #$F0
    sta $05A0,x
    pla
    and #$0F
    sta $05C0,x
    jmp b13_loc_AD5F
b13_loc_AD44:
    lda #$00
    sta $05A0,x
    lda #$F8
    ldy $0106,x
    cpy #$04
    bcs b13_loc_AD54
    lda #$08
b13_loc_AD54:
    sta $05C0,x
    dec $0106,x
    bne b13_loc_AD5F
    dec $0640,x
b13_loc_AD5F:
    lda #$13
    sta $00
    lda #$01
    sta $01
    jsr sub_EF0C
    jsr sub_DEF1
    lda $00
    and #$02
    beq b13_loc_AD82
    lda #$01
    sta $0640,x
    lda #$08
    sta $0106,x
    lda $05E0,x
    bmi b13_loc_AD83
b13_loc_AD82:
    rts
b13_loc_AD83:
    jsr sub_E0E3
    ldx $4A
    lda #$84
b13_loc_AD8A:
    sta $02
    lda #$06
    sta $01
    lda #$20
    sta $03
    lsr $0420,x
    lda #$00
    sta $0156,x

b13_sub_AD9C:
    ldy $02
    jsr sub_DE8E
    bcs b13_loc_ADCD
    ldy $01
    ldx $00
    lda b13_dat_ADE7,y
    sta $0420,x
    and #$40
    ora $03
    sta $0440,x
    lda b13_dat_ADE0,y
    sta $0580,x
    lda b13_dat_ADD9,y
    sta $05C0,x
    cpy #$04
    bcc b13_loc_ADC7
    inc $0460,x
b13_loc_ADC7:
    ldx $4A
    dec $01
    bpl b13_sub_AD9C
b13_loc_ADCD:
    ldx $4A
    rts
b13_dat_ADD0:
    .byte $60,$60,$01,$01,$01,$01,$01,$60,$60
b13_dat_ADD9:
    .byte $03,$03,$02,$02,$00,$00,$00
b13_dat_ADE0:
    .byte $01,$01,$02,$02,$02,$00,$02
b13_dat_ADE7:
    .byte $D8,$98,$D8,$98,$D8,$D8,$98,$A5,$A8,$C9,$03,$D0,$0A,$A5,$1B,$C9
    .byte $04,$B0,$04,$5E,$20,$04,$60,$A9,$90,$9D,$26,$01,$A9,$02,$85,$03
    .byte $D0,$0A
b13_loc_AE09:
    rts
b13_loc_AE0A:
    lda #$80
    sta $0126,x
    lda #$02
    sta $03
    inc $0640,x
    lda $0640,x
    cmp #$82
    bcc b13_loc_AE09
    lda #$00
    sta $0640,x
    lda $0106,x
    cmp #$08
    bne b13_loc_AE2E
    lda #$00
    sta $0106,x
b13_loc_AE2E:
    inc $0106,x
    pha
    lda $0126,x
    jsr sub_E235
    pla
    tay
    lda $00
    cmp $03
    bcs b13_loc_AE09
    lda b13_dat_AEAE,y
    sta $00
    lda $B0
    and #$07
    ora $00
    tay
    lda b13_dat_AEB6,y
    tay
    cpy #$05
    bcs b13_loc_AE67
    sec
    lda $04C0
    sbc b13_dat_AECE,y
    sta $08
    lda $04E0
    sbc #$00
    bcc b13_loc_AEAD
    jmp b13_loc_AE75
b13_loc_AE67:
    clc
    lda $04C0
    adc b13_dat_AECE,y
    sta $08
    lda $04E0
    adc #$00
b13_loc_AE75:
    sta $09
    lda $0520
    sta $0A
    lda $0540
    sta $0B
    jsr sub_DBFC
    ldx $4A
    lda $00
    ldy #$04
b13_loc_AE8A:
    cmp b13_dat_AED7,y
    beq b13_loc_AEAD
    dey
    bpl b13_loc_AE8A
    lda $08
    sta $0A
    lda $09
    sta $0B
    clc
    lda $1A
    adc #$D8
    sta $08
    lda $1B
    adc #$00
    sta $09
    ldy $0126,x
    jsr sub_DE62
b13_loc_AEAD:
    rts
b13_dat_AEAE:
    .byte $10,$00,$08,$10,$08,$00,$08,$10
b13_dat_AEB6:
    .byte $01,$02,$03,$01,$02,$03,$02,$03,$04,$05,$06,$04,$05,$06,$06,$04
    .byte $07,$08,$09,$07,$08,$09,$07,$08
b13_dat_AECE:
    .byte $70,$60,$40,$20,$00,$20,$40,$60,$70
b13_dat_AED7:
    .byte $01,$02,$0A,$0B,$0F
b13_loc_AEDC:
    jsr sub_E2D9
    bcc b13_loc_AEE5
    lsr $0420,x
    rts
b13_loc_AEE5:
    lda #$83
    sta $0420,x
    lda $0460,x
    bne b13_loc_AEF2
    sta $0480,x
b13_loc_AEF2:
    lda #$13
    sta $00
    lda #$01
    sta $01
    jsr sub_EF0C
    jsr sub_DEF7
    lda $00
    and #$03
    beq b13_loc_AF1D
    lda $05E0,x
    bpl b13_loc_AF15
    jsr sub_E0E3
    ldx $4A
    lda #$85
    jmp b13_loc_AD8A
b13_loc_AF15:
    lda $0460,x
    bne b13_loc_AF1D
    inc $0460,x
b13_loc_AF1D:
    rts
b13_loc_AF1E:
    jsr sub_E2D9
    bcc b13_loc_AF2C
    lsr $0420,x
    lda #$00
    sta $0156,x
    rts
b13_loc_AF2C:
    lda $0420,x
    and #$F7
    sta $0420,x
    ldy $0116,x
    cpy #$03
    bne b13_loc_AF59
    lda $0460,x
    cmp #$14
    bcc b13_loc_AF97
    beq b13_loc_AF53
    jsr sub_E0E3
    ldx $4A
    lda #$27
    jsr queue_sound
    lda #$88
    jmp b13_loc_AD8A
b13_loc_AF53:
    lda #$00
    sta $0156,x
    rts
b13_loc_AF59:
    lda $0460,x
    and #$FC
    sta $00
    lda $0460,x
    and #$03
    beq b13_loc_AF6B
    cmp #$03
    bcc b13_loc_AF75
b13_loc_AF6B:
    lda #$00
    sta $0480,x
    lda $00
    sta $0460,x
b13_loc_AF75:
    lda $00
    beq b13_loc_AF97
    dec $0126,x
    bpl b13_loc_AF97
    sec
    lda $00
    sbc #$04
    sta $0460,x
    dec $0116,x
    ldy $0116,x
    lda b13_dat_B010,y
    sta $05E0,x
    lda #$32
    sta $0126,x
b13_loc_AF97:
    jsr sub_DEF1
    lda $00
    and #$02
    bne b13_loc_AFC3
    cpx $64
    beq b13_loc_AFAB
    lda #$00
    sta $0136,x
    beq b13_loc_AFFD
b13_loc_AFAB:
    inc $0136,x
    lda $0136,x
    cmp #$28
    bcc b13_loc_AFFD
    ldy $0116,x
    lda b13_dat_B011,y
    sta $05E0,x
    lda #$00
    sta $0136,x
b13_loc_AFC3:
    lda $0460,x
    and #$FC
    ora #$01
    jsr sub_EDEB
    lda #$32
    sta $0126,x
    ldy $0116,x
    lda $05E0,x
    cmp b13_dat_B00D,y
    bcs b13_loc_AFFD
    inc $0116,x
    clc
    lda $0460,x
    adc #$04
    sta $0460,x
    cpy #$02
    bne b13_loc_AFFD
    lda $0420,x
    and #$FC
    sta $0420,x
    lda $0440,x
    and #$C0
    sta $0440,x
b13_loc_AFFD:
    ldy $0116,x
    lda b13_dat_B014,y
    sta $00
    lda #$02
    sta $01
    jsr sub_EF0C
    rts
b13_dat_B00D:
    .byte $09,$05,$01
b13_dat_B010:
    .byte $0A
b13_dat_B011:
    .byte $08,$04,$00
b13_dat_B014:
    .byte $10,$14,$14,$14,$20,$BA,$DE,$60,$20,$CA,$E2,$90,$09,$5E,$20,$04
    .byte $A9,$00,$9D,$56,$01,$60,$BD,$20,$04,$29,$F7,$9D,$20,$04,$A9,$0A
    .byte $9D,$46,$01,$BD,$40,$06,$30,$DC,$C9,$02,$90,$03,$4C,$C5,$B0,$DE
    .byte $06,$01,$10,$2D,$A0,$00,$A5,$B0,$29,$07,$C9,$05,$90,$01,$C8,$98
    .byte $9D,$40,$06,$9D,$60,$04,$B9,$33,$B1,$9D,$06,$01,$B9,$2D,$B1,$9D
    .byte $A0,$05,$B9,$2F,$B1,$9D,$C0,$05,$B9,$31,$B1,$9D,$60,$05,$20,$7B
    .byte $E2,$E4,$64,$D0,$0C,$A9,$02,$9D,$40,$06,$A9,$1E,$9D,$06,$01,$D0
    .byte $27,$BD,$40,$06,$F0,$22,$38,$BD,$A0,$05,$E9,$05,$9D,$A0,$05,$BD
    .byte $C0,$05,$E9,$00,$9D,$C0,$05,$38,$BD,$60,$05,$E9,$01,$9D,$60,$05
    .byte $BD,$80,$05,$E9,$00,$9D,$80,$05,$A9,$00,$9D,$80,$04,$A9,$10,$85
    .byte $00,$A9,$05,$85,$01,$20,$0C,$EF,$20,$F1,$DE,$BD,$E0,$05,$30,$3B
    .byte $60,$BD,$40,$06,$C9,$02,$D0,$17,$DE,$06,$01,$F0,$0C,$A0,$01,$20
    .byte $4C,$D3,$A9,$02,$9D,$60,$04,$D0,$CF,$FE,$40,$06,$FE,$60,$04,$BD
    .byte $60,$04,$C9,$09,$F0,$0B,$C9,$06,$90,$C3,$A9,$0B,$9D,$46,$01,$D0
    .byte $BC,$A9,$00,$9D,$40,$06,$20,$EB,$ED,$F0,$AD,$A9,$0A,$9D,$60,$04
    .byte $BD,$20,$04,$29,$C0,$09,$10,$9D,$20,$04,$BD,$40,$04,$29,$C0,$09
    .byte $20,$9D,$40,$04,$A0,$92,$20,$8E,$DE,$A9,$00,$9D,$56,$01,$A9,$80
    .byte $9D,$40,$06,$A0,$00,$20,$4C,$D3,$60,$99,$62,$00,$01,$00,$92,$1E
    .byte $32
b13_loc_B135:
    cpx $64
    bne b13_loc_B146
    sec
    lda $0600,x
    sbc $0600
    bcc b13_loc_B153
    cmp #$08
    bcc b13_loc_B153
b13_loc_B146:
    lda $0460,x
    bne b13_loc_B16E
    sta $0480,x
    sta $0640,x
    beq b13_loc_B16E
b13_loc_B153:
    lda $0460,x
    cmp #$02
    bne b13_loc_B16E
    lda $0480,x
    bne b13_loc_B16E
    jsr b12_sub_890C
    lda #$E0
    sta $05A0
    lda #$04
    sta $05C0
    ldx $4A
b13_loc_B16E:
    lda #$27
    sta $00
    lda #$04
    sta $01
    jsr sub_EF0C
    rts
b13_loc_B17A:
    lda $0460,x
    cmp #$06
    bne b13_loc_B188
    lda #$03
    sta $0460,x
    beq b13_loc_B188
b13_loc_B188:
    jsr sub_DEF1
    rts
b13_loc_B18C:
    lda $05E0,x
    bpl b13_loc_B1A9
    ldx #$0F
b13_loc_B193:
    lda $0410,x
    cmp #$AA
    bne b13_loc_B19F
    lda #$00
    sta $0430,x
b13_loc_B19F:
    dex
    bpl b13_loc_B193
    ldx $4A
    lda #$01
    jmp loc_F0FD
b13_loc_B1A9:
    lda $0420,x
    and #$08
    beq b13_loc_B1EF
    inc $0640,x
    lda $0640,x
    cmp #$60
    bne b13_loc_B1EE
    lda $18
    sta $04C0,x
    lda $19
    sta $04E0,x
    inc $04E0,x
    lda #$30
    sta $0520,x
    lda #$00
    sta $0640,x
    lda #$C3
    sta $0420,x
    lda #$06
    sta $04
    jsr sub_F659
    ldx $4A
    lda #$00
b13_loc_B1E1:
    jsr sub_EDEB
    lda #$00
    sta $0640,x
    lda #$F0
    sta $0106,x
b13_loc_B1EE:
    rts
b13_loc_B1EF:
    lda $0640,x
    cmp #$01
    bcc b13_loc_B1F9
    jmp b13_loc_B294
b13_loc_B1F9:
    dec $0106,x
    lda $0106,x
    bne b13_loc_B215
b13_loc_B201:
    lda #$03
    jsr sub_EDEB
    lda #$93
    sta $0420,x
    jsr sub_E27B
    lda #$01
    sta $0640,x
    bne b13_loc_B290
b13_loc_B215:
    cmp #$60
    bne b13_loc_B21E
    lda #$01
    jsr sub_EDEB
b13_loc_B21E:
    lda $0414
    cmp #$9F
    bne b13_loc_B201
    lda $0434
    bpl b13_loc_B201
    and #$40
    ora #$83
    sta $0420,x
    and #$40
    ora #$80
    sta $0440,x
    lda $04D4
    sta $04C0,x
    lda $04F4
    sta $04E0,x
    lda $0534
    sta $0520,x
    lda $0554
    sta $0540,x
    sec
    lda #$14
    sta $0B
    jsr sub_E0CD
    lda $0460,x
    beq b13_loc_B28A
    cmp #$03
    bne b13_loc_B290
    ldy #$03
    sty $02
b13_loc_B265:
    ldy #$AB
    jsr sub_DE8E
    bcs b13_loc_B288
    ldx $00
    ldy $02
    lda b13_dat_B3DA,y
    sta $0420,x
    and #$40
    sta $0440,x
    lda b13_dat_B3DE,y
    tay
    jsr sub_D34C
    ldx $4A
    dec $02
    bpl b13_loc_B265
b13_loc_B288:
    lda #$00
b13_loc_B28A:
    sta $0460,x
    sta $0480,x
b13_loc_B290:
    jsr sub_DEF7
    rts
b13_loc_B294:
    bne b13_loc_B2D8
    lda $0460,x
    cmp #$04
    bne b13_loc_B2A2
    lda #$00
    sta $0480,x
b13_loc_B2A2:
    lda $0540,x
    bmi b13_loc_B2D4
    bne b13_loc_B2B0
    lda $0520,x
    cmp #$90
    bcc b13_loc_B2D4
b13_loc_B2B0:
    lda #$00
    sta $0540,x
    lda #$90
    sta $0520,x
    lda #$83
    sta $0420,x
    jsr sub_E27B
    inc $0640,x
    ldy #$00
    jsr sub_D34C
    lda #$1E
    sta $0106,x
    lda #$1A
    jsr sub_EDEB
b13_loc_B2D4:
    jsr sub_DEF1
    rts
b13_loc_B2D8:
    lda $0640,x
    cmp #$03
    bcs b13_loc_B355
    lda $0460,x
    bne b13_loc_B2E7
    sta $0480,x
b13_loc_B2E7:
    dec $0106,x
    bne b13_loc_B312
    jsr sub_E27B
    inc $0116,x
    lda #$2E
    sta $0106,x
    lda $0116,x
    and #$01
    bne b13_loc_B30D
    lda #$0A
    jsr sub_EDEB
    lda #$FF
    sta $0106,x
    inc $0640,x
    bne b13_loc_B351
b13_loc_B30D:
    lda #$05
    jsr sub_EDEB
b13_loc_B312:
    lda $0460,x
    cmp #$07
    bne b13_loc_B348
    lda $0480,x
    bne b13_loc_B351
    jsr sub_E27B
    jsr sub_E0F6
    sta $02
    ldy #$AA
    jsr sub_DE8E
    bcs b13_loc_B34C
    ldx $00
    ldy $02
    tya
    asl a
    asl a
    asl a
    asl a
    and #$40
    ora #$89
    sta $0420,x
    lda b13_dat_B3E2,y
    tay
    jsr sub_D34C
    ldx $4A
    bne b13_loc_B351
b13_loc_B348:
    cmp #$09
    bne b13_loc_B351
b13_loc_B34C:
    lda #$00
    jsr sub_EDEB
b13_loc_B351:
    jsr sub_DEF7
    rts
b13_loc_B355:
    ldy $0460,x
    cpy #$0C
    bcc b13_loc_B361
    lda #$88
    sta $0520,x
b13_loc_B361:
    lda $0420,x
    ora #$04
    sta $0420,x
    eor b13_dat_B3E1,y
    and #$C0
    sta $0440,x
    cpy #$18
    bcc b13_loc_B37A
    lda #$14
    sta $0460,x
b13_loc_B37A:
    cpy #$14
    bcc b13_loc_B383
    ldy #$1E
    jsr sub_D34C
b13_loc_B383:
    lda $0106,x
    bpl b13_loc_B39A
    jsr sub_E1F6
    lda $0B
    bne b13_loc_B3B8
    lda $0A
    cmp #$08
    bcs b13_loc_B3B8
    lda #$40
    sta $0106,x
b13_loc_B39A:
    dec $0106,x
    bne b13_loc_B3B8
b13_loc_B39F:
    lda $0116,x
    and #$04
    beq b13_loc_B3B0
    lda $0434
    bpl b13_loc_B3B0
    lda #$15
    jmp b13_loc_B1E1
b13_loc_B3B0:
    ldy #$00
    jsr sub_D34C
    jmp b13_loc_B201
b13_loc_B3B8:
    ldy $04C0,x
    lda $0420,x
    and #$40
    bne b13_loc_B3CD
    lda $04E0,x
    beq b13_loc_B3D6
    cpy #$80
    bcc b13_loc_B3D6
    bcs b13_loc_B39F
b13_loc_B3CD:
    lda $04E0,x
    bne b13_loc_B3D6
    cpy #$80
    bcc b13_loc_B39F
b13_loc_B3D6:
    jsr sub_DEF1
    rts
b13_dat_B3DA:
    .byte $99,$99,$D9,$D9
b13_dat_B3DE:
    .byte $1C,$1D,$1C
b13_dat_B3E1:
    .byte $1D
b13_dat_B3E2:
    .byte $09,$0A,$0B,$0C,$0D,$0C,$0B,$0A,$00,$00,$00,$40,$00,$40,$00,$40
    .byte $00,$40,$00,$00,$00,$00,$00,$00,$00
b13_loc_B3FB:
    lda $0420,x
    and #$08
    beq b13_loc_B465
    lda #$01
    sta $0540,x
    ldx #$04
b13_loc_B409:
    stx $03
    lda b13_dat_B460,x
    pha
    tay
    jsr sub_DEAA
    pla
    tay
    lda $03
    ora #$08
    tax
    jsr sub_DEAA
    clc
    lda #$08
    sta $0B
    jsr sub_E0AA
    ldx $03
    lda #$87
    sta $0430,x
    sta $0438,x
    lda #$20
    sta $0450,x
    sta $0458,x
    lda #$01
    sta $0136,x
    sta $013E,x
    sta $0146,x
    sta $014E,x
    lda #$70
    sta $04D0,x
    lda #$D0
    sta $04D8,x
    lda #$01
    sta $04F0,x
    sta $04F8,x
    dex
    bpl b13_loc_B409
    ldx $4A
    lsr $0420,x
    rts
b13_dat_B460:
    .byte $D0,$D0,$D0,$D0,$AF
b13_loc_B465:
    dec $0136,x
    bne b13_loc_B48B
    jsr sub_E0F6
    sta $00
    ldy $0580,x
    tya
    clc
    adc $00
    and #$07
    sta $00
    iny
    cpy #$02
    bne b13_loc_B481
    ldy #$FF
b13_loc_B481:
    tya
    sta $0580,x
    jsr sub_F8C1
    jmp b13_loc_B48E
b13_loc_B48B:
    jsr sub_F8CB
b13_loc_B48E:
    ldx $4A
    lda #$A0
    ldy $0106,x
    cpy #$04
    bcc b13_loc_B49B
    ora #$40
b13_loc_B49B:
    sta $0440,x
    rts
    .byte $A9,$1B,$85,$00,$A9,$02,$85,$01,$20,$0C,$EF,$4C,$30,$F0,$A5,$19
    .byte $C9,$06,$D0,$0D,$A5,$18,$C9,$F0,$90,$07,$5E,$20,$04,$20,$1A,$ED
    .byte $60,$FE,$06,$01,$BC,$40,$06,$BD,$06,$01,$D9,$0D,$B5,$D0,$38,$A9
    .byte $00,$9D,$06,$01,$FE,$40,$06,$C0,$05,$D0,$03,$9D,$40,$06,$B9,$07
    .byte $B5,$85,$08,$A9,$00,$85,$09,$A5,$18,$85,$0A,$A5,$19,$85,$0B,$E6
    .byte $0B,$84,$02,$A0,$D1,$20,$62,$DE,$B0,$0D,$A6,$00,$A4,$02,$B9,$13
    .byte $B5,$A8,$20,$4C,$D3,$A6,$4A,$60,$90,$60,$90,$48,$60,$30,$3C,$5A
    .byte $32,$1E,$28,$14,$23,$23,$22,$23,$22,$22,$BD,$E0,$05,$10,$36,$BD
    .byte $26,$01,$D0,$1C,$48,$A9,$80,$9D,$40,$04,$20,$7B,$E2,$BD,$20,$04
    .byte $49,$40,$9D,$20,$04,$A0,$36,$20,$4C,$D3,$A9,$09,$20,$EB,$ED,$68
    .byte $C9,$25,$F0,$0C,$FE,$26,$01,$A9,$00,$9D,$80,$04,$20,$BA,$DE,$60
    .byte $A9,$00,$4C,$FD,$F0,$BD,$20,$04,$29,$08,$F0,$20,$A5,$19,$C9,$0A
    .byte $D0,$19,$A9,$D3,$9D,$20,$04,$A9,$40,$9D,$40,$04,$A9,$13,$9D,$16
    .byte $01,$A9,$3C,$9D,$06,$01,$A9,$02,$20,$EB,$ED,$60,$BD,$40,$06,$C9
    .byte $01,$B0,$53,$BD,$60,$04,$C9,$02,$D0,$44,$A9,$00,$9D,$80,$04,$BD
    .byte $C0,$05,$10,$3E,$BD,$40,$05,$D0,$39,$BC,$16,$01,$B9,$AA,$B6,$A8
    .byte $BD,$20,$05,$D9,$C7,$B6,$90,$2A,$B9,$C7,$B6,$9D,$20,$05,$B9,$D9
    .byte $B6,$9D,$C0,$04,$A9,$03,$20,$EB,$ED,$A9,$01,$9D,$06,$01,$FE,$16
    .byte $01,$B9,$AB,$B6,$10,$05,$A9,$30,$9D,$06,$01,$FE,$40,$06,$20,$F7
    .byte $DE,$60,$20,$F1,$DE,$60,$F0,$03,$4C,$8F,$B6,$20,$F7,$DE,$BD,$60
    .byte $04,$F0,$06,$C9,$04,$90,$05,$A9,$00,$20,$EB,$ED,$20,$7B,$E2,$DE
    .byte $06,$01,$F0,$01,$60,$BC,$16,$01,$B9,$AA,$B6,$10,$74,$FE,$16,$01
    .byte $C9,$FF,$D0,$05,$A9,$00,$9D,$16,$01,$A0,$00,$A9,$05,$85,$03,$A9
    .byte $01,$85,$04,$BD,$20,$04,$29,$40,$F0,$06,$A0,$04,$A9,$09,$85,$03
    .byte $A9,$00,$85,$09,$85,$08,$A9,$0A,$85,$0B,$84,$02,$A9,$00,$85,$05
    .byte $B9,$D8,$B6,$85,$0A,$DD,$C0,$04,$D0,$02,$E6,$05,$A0,$D4,$20,$62
    .byte $DE,$B0,$2E,$A6,$00,$18,$A5,$04,$9D,$06,$01,$69,$1E,$85,$04,$A4
    .byte $02,$B9,$CF,$B6,$9D,$16,$01,$A5,$05,$9D,$26,$01,$A5,$4A,$9D,$36
    .byte $01,$A6,$4A,$C8,$C4,$03,$D0,$C2,$FE,$40,$06,$A9,$05,$20,$EB,$ED
    .byte $60,$BC,$16,$01,$B9,$AA,$B6,$A8,$B9,$E1,$B6,$9D,$20,$04,$B9,$BF
    .byte $B6,$A8,$20,$4C,$D3,$A9,$01,$20,$EB,$ED,$A9,$00,$9D,$40,$06,$60
    .byte $20,$7B,$E2,$BD,$06,$01,$F0,$0A,$BD,$60,$04,$C9,$08,$D0,$08,$4C
    .byte $70,$B6,$A9,$00,$9D,$80,$04,$20,$F7,$DE,$60,$05,$06,$07,$80,$00
    .byte $80,$01,$80,$02,$03,$80,$04,$05,$06,$07,$80,$00,$01,$80,$02,$FF
    .byte $24,$25,$26,$27,$28,$29,$2A,$2B,$64,$94,$44,$94,$44,$94,$64,$94
    .byte $98,$68,$98,$48,$98,$48,$98,$68,$88,$28,$58,$78,$A8,$D8,$A8,$78
    .byte $58,$28,$93,$93,$93,$93,$D3,$D3,$D3,$D3,$BD,$20,$04,$29,$08,$F0
    .byte $10,$DE,$06,$01,$D0,$05,$A9,$91,$9D,$20,$04,$A9,$00,$9D,$80,$04
    .byte $60,$BD,$40,$06,$C9,$01,$B0,$57,$BD,$20,$05,$DD,$16,$01,$90,$17
    .byte $BD,$60,$04,$C9,$02,$D0,$0F,$A9,$D5,$85,$02,$A9,$03,$85,$01,$A9
    .byte $00,$85,$03,$20,$94,$AD,$60,$BD,$26,$01,$F0,$2A,$BC,$36,$01,$38
    .byte $B9,$20,$05,$FD,$20,$05,$C9,$20,$B0,$1C,$A9,$01,$99,$06,$01,$A9
    .byte $06,$99,$60,$04,$A0,$00,$20,$4C,$D3,$A9,$81,$9D,$20,$04,$A9,$0A
    .byte $9D,$06,$01,$FE,$40,$06,$20,$F1,$DE,$A9,$00,$20,$EB,$ED,$60,$D0
    .byte $28,$DE,$06,$01,$D0,$F0,$20,$7B,$E2,$A0,$02,$BD,$20,$05,$C9,$58
    .byte $B0,$04,$20,$F6,$E0,$A8,$B9,$A5,$B7,$A8,$20,$4C,$D3,$18,$A9,$10
    .byte $85,$0B,$20,$AA,$E0,$FE,$40,$06,$60,$BD,$40,$04,$30,$04,$5E,$20
    .byte $04,$60,$BD,$C0,$04,$C9,$E0,$B0,$0A,$BD,$20,$05,$C9,$98,$B0,$03
    .byte $4C,$55,$B7,$4C,$0F,$B7,$31,$32,$33,$34,$35,$34,$33,$32,$60
b13_loc_B7AE:
    lda $05E0,x
    bpl b13_loc_B7D0
    lda planet
    beq b13_loc_B7BC
    ldy #$8F
    jsr sub_DE8E
b13_loc_B7BC:
    ldy $0126,x
    lda $0400,y
    cmp #$DC
    bne b13_loc_B7CB
    lda #$00
    sta $0420,y
b13_loc_B7CB:
    lda #$00
    jmp loc_F0FD
b13_loc_B7D0:
    lda $0420,x
    and #$08
    beq b13_loc_B7FC
    lda #$40
    sta $0440,x
    inc $0640,x
    lda $0640,x
    cmp #$5A
    bne b13_loc_B7F6
    lda #$93
    sta $0420,x
    lda #$00
    sta $0640,x
    lda #$11
    jsr sub_EDEB
    rts
b13_loc_B7F6:
    lda #$09
    jsr sub_EDEB
    rts
b13_loc_B7FC:
    lda #$14
    sta $30
    lda #$08
    sta $2F
    lda $0640,x
    cmp #$01
    bcs b13_loc_B864
    jsr sub_DF24
    lda $06
    beq b13_loc_B85E
b13_loc_B812:
    jsr sub_E27B
    jsr sub_E1F6
    lda $B0
    and #$01
    beq b13_loc_B833
    lda #$40
    sta $0106,x
    lda #$00
    jsr sub_EDEB
    lda #$01
    sta $0640,x
    ldy #$37
    jsr sub_D34C
    rts
b13_loc_B833:
    lda $B0
    lsr a
    and #$03
    sta $00
    lda $0A
    cmp #$30
    bcc b13_loc_B846
    lda $00
    ora #$04
    sta $00
b13_loc_B846:
    ldy $00
    lda b13_dat_B9E6,y
    sta $0640,x
    tay
    lda b13_dat_B9EC,y
    jsr sub_EDEB
    lda #$00
    sta $0106,x
    sta $0116,x
    rts
b13_loc_B85E:
    lda #$11
    jsr sub_EDEB
    rts
b13_loc_B864:
    bne b13_loc_B889
    dec $0106,x
    bne b13_loc_B879
    ldy #$00
    jsr sub_D34C
    jsr sub_E27B
    jsr sub_E1F6
    jmp b13_loc_B833
b13_loc_B879:
    lda $0460,x
    cmp #$04
    bne b13_loc_B885
    lda #$00
    sta $0460,x
b13_loc_B885:
    jsr sub_DF24
    rts
b13_loc_B889:
    lda $0640,x
    cmp #$03
    bcs b13_loc_B8A5
b13_loc_B890:
    jsr b13_sub_B97E
    bcs b13_loc_B8A2
    lda $0116,x
    beq b13_loc_B8B1
    ldy $0126,x
    lda #$00
    sta $0420,y
b13_loc_B8A2:
    jmp b13_loc_B812
b13_loc_B8A5:
    bne b13_loc_B8D0
    jsr b13_sub_B97E
    bcs b13_loc_B8A2
    lda $0116,x
    bne b13_loc_B8B5
b13_loc_B8B1:
    jsr sub_DEF7
    rts
b13_loc_B8B5:
    inc $0460,x
    lda #$18
    sta $0106,x
    lda #$06
    sta $0640,x
    lda $0420,x
    and #$EF
    sta $0420,x
    ldy #$2C
    jsr sub_D34C
    rts
b13_loc_B8D0:
    lda $0640,x
    cmp #$05
    bcs b13_loc_B908
    jsr b13_sub_B97E
    bcs b13_loc_B8A2
    lda $0116,x
    beq b13_loc_B8B1
    lda $0420,x
    and #$EF
    sta $0420,x
    ldy #$2C
    jsr sub_D34C
    ldy $0126,x
    sec
    lda $0520,x
    sbc $0520,y
    cmp #$1C
    bcs b13_loc_B8FF
    jmp b13_loc_B965
b13_loc_B8FF:
    lda #$0D
    jsr sub_EDEB
    jsr sub_DEF1
    rts
b13_loc_B908:
    bne b13_loc_B90D
    jmp b13_loc_B890
b13_loc_B90D:
    lda $0106,x
    beq b13_loc_B921
    dec $0106,x
    bne b13_loc_B944
    ldy #$2E
    jsr sub_D34C
    lda #$FD
    sta $05C0,x
b13_loc_B921:
    lda $05A0,x
    ora $05C0,x
    beq b13_loc_B944
    clc
    lda $05A0,x
    adc #$28
    sta $05A0,x
    lda $05C0,x
    adc #$00
    sta $05C0,x
    bcc b13_loc_B944
    ldy #$2E
    jsr sub_D34C
    inc $0460,x
b13_loc_B944:
    lda #$00
    sta $0480,x
    jsr sub_DF24
    ldy $0126,x
    lda $05
    bne b13_loc_B965
    sec
    lda $04C0,x
    sbc $04C0,y
    bcs b13_loc_B960
    eor #$FF
    adc #$01
b13_loc_B960:
    cmp #$04
    bcc b13_loc_B965
    rts
b13_loc_B965:
    lda #$00
    sta $0420,y
    lda #$00
    sta $0640,x
    sta $05A0,x
    sta $05C0,x
    lda $0420,x
    ora #$10
    sta $0420,x
    rts

b13_sub_B97E:
    ldy $0640,x
    lda $0460,x
    cmp b13_dat_B9F0,y
    bcc b13_loc_B9E2
    bne b13_loc_B9DD
    lda $0480,x
    bne b13_loc_B9E2
    lda $0420,x
    and #$C1
    sta $02
    ldy #$DC
    jsr sub_DE8E
    bcs b13_loc_B9E4
    lda $00
    sta $0126,x
    ldy $0640,x
    tax
    lda $02
    sta $0420,x
    lda $4A
    sta $0106,x
    lda b13_dat_B9F4,y
    sta $0640,x
    lda b13_dat_B9F8,y
    pha
    lda b13_dat_B9FC,y
    sta $0116,x
    sta $0126,x
    lda b13_dat_BA00,y
    sta $0580,x
    lda b13_dat_BA04,y
    sta $05C0,x
    jsr sub_DEBA
    pla
    tay
    jsr sub_D34C
    ldx $4A
    inc $0460,x
b13_loc_B9DD:
    lda #$00
    sta $0480,x
b13_loc_B9E2:
    clc
    rts
b13_loc_B9E4:
    sec
    rts
b13_dat_B9E6:
    .byte $03,$04,$04,$05,$02,$03
b13_dat_B9EC:
    .byte $02,$03,$0E,$05
b13_dat_B9F0:
    .byte $0A,$0E,$0F,$06
b13_dat_B9F4:
    .byte $0B,$0F,$00,$01
b13_dat_B9F8:
    .byte $01,$00,$33,$32
b13_dat_B9FC:
    .byte $31,$33,$20,$00
b13_dat_BA00:
    .byte $00,$08,$1C,$20
b13_dat_BA04:
    .byte $06,$1C,$04,$20,$20,$04
b13_loc_BA0A:
    lda $0640,x
    cmp #$01
    bcs b13_loc_BA38
    jsr sub_DEF1
    lda $0116,x
    beq b13_loc_BA27
    dec $0116,x
    bne b13_loc_BA26
    lda $0420,x
    eor #$40
    sta $0420,x
b13_loc_BA26:
    rts
b13_loc_BA27:
    dec $0126,x
    bne b13_loc_BA37
    ldy $0106,x
    lda #$01
    sta $0116,y
    lsr $0420,x
b13_loc_BA37:
    rts
b13_loc_BA38:
    bne b13_loc_BA59
    lda #$04
    sta $2F
    sta $30
    jsr sub_DF24
    lda $05
    ora $06
b13_dat_BA47:
    beq b13_loc_BA59
    inc $0640,x
    ldy #$00
    jsr sub_D34C
    ldy $0106,x
    lda #$01
    sta $0116,y
b13_loc_BA59:
    rts
    .byte $60

b13_sub_BA5B:
    lda $2B
    bne b13_loc_BA86
    ldx #$1F
    stx $4A
b13_loc_BA63:
    lda $0420,x
    bpl b13_loc_BA7E
    lda #$BA
    pha
    lda #$7D
    pha
    ldy $0400,x
    lda b13_dat_BA47,y
    sta $08
    lda b13_dat_BAF7,y
    sta $09
    jmp ($08)
b13_loc_BA7E:
    dec $4A
    ldx $4A
    cpx #$10
    bcs b13_loc_BA63
b13_loc_BA86:
    rts
    .byte $F4,$D9,$78,$8C,$B5,$06,$3B,$13,$27,$6E,$7F,$D6,$13,$7A,$94,$94
    .byte $C5,$F2,$2D,$CC,$DC,$00,$1E,$64,$92,$F2,$16,$92,$92,$F2,$16,$92
    .byte $38,$7B,$7C,$8E,$79,$BC,$18,$32,$87,$D3,$5C,$F2,$C4,$65,$65,$66
    .byte $8C,$8D,$FA,$28,$89,$F4,$46,$96,$DB,$24,$39,$9E,$F4,$2E,$01,$CF
    .byte $14,$0A,$DC,$B8,$30,$30,$2C,$87,$30,$30,$1E,$44,$54,$67,$7A,$87
    .byte $1C,$EE,$24,$F6,$F6,$E6,$BF,$BF,$E8,$53,$30,$93,$35,$23,$A3,$8B
    .byte $8B,$C7,$CD,$95,$7B,$48,$30,$14,$7A,$8C,$30,$0D,$FB,$30,$FB,$FB
b13_dat_BAF7:
    .byte $D9,$D9,$D9,$D9,$D9,$A2,$C7,$3A,$80,$A3,$E0,$5B,$E0,$5B,$A4,$D2
    .byte $D2,$D2,$D2,$D2,$4E,$8A,$F4,$40,$66,$AC,$AC,$AC,$AC,$AC,$AC,$EE
    .byte $87,$9F,$AD,$19,$E9,$30,$AD,$AE,$AE,$AE,$AE,$AE,$0A,$D9,$C8,$DB
    .byte $01,$01,$01,$01,$01,$01,$5A,$5A,$EC,$05,$18,$2B,$3E,$5A,$5A,$5A
    .byte $91,$92,$93,$93,$93,$94,$94,$95,$95,$95,$95,$95,$96,$96,$96,$96
    .byte $96,$96,$97,$97,$98,$99,$9A,$9A,$9A,$9A,$9B,$9B,$9A,$9A,$9B,$9B
    .byte $9C,$9C,$9C,$9D,$9E,$9E,$9F,$9F,$9F,$9F,$A0,$96,$A0,$A1,$A1,$A1
    .byte $A1,$A1,$A1,$A2,$A2,$A2,$A3,$A3,$A3,$A4,$A4,$A4,$ED,$EE,$EF,$A4
    .byte $AD,$AE,$AE,$EF,$F0,$F0,$AF,$F0,$F0,$F0,$AF,$F0,$EF,$EF,$EF,$F0
    .byte $B0,$AD,$F0,$F0,$F0,$F2,$F3,$F3,$F3,$F5,$F0,$F5,$B1,$F6,$F6,$F7
    .byte $F7,$F7,$F7,$F8,$F9,$FA,$F0,$FB,$B1,$B1,$F0,$F0,$B3,$F0,$B3,$B3
    .byte $A4,$A4,$A4,$A4,$A4,$A5,$A6,$A7,$A7,$A8,$A8,$A9,$A8,$A9,$A9,$A9
    .byte $A9,$A9,$A9,$A9,$AA,$AA,$AB,$AC,$AC,$AC,$AC,$AC,$AC,$AC,$AC,$AC
    .byte $F9,$B4,$B4,$B5,$B6,$F0,$B7,$B7,$B7,$B7,$B7,$B7,$BA,$FC,$AC,$AC
    .byte $AD,$AD,$AD,$AD,$AD,$AD,$BA,$BA,$FC,$FD,$FD,$FD,$FD,$BA,$BA,$BA
    .byte $AC,$AC,$AC,$AD,$F9,$B4,$B4,$B5,$B7,$F0,$B7,$B7,$B7,$B7,$B7,$B7
    .byte $BA,$FD,$AC,$AC,$AD,$AD,$AD,$AD,$AD,$AD,$BA,$BA,$FD,$FD,$FD,$FD
    .byte $FD,$BA,$BA,$BA,$00,$00,$00,$00,$00,$10,$10,$00,$00,$24,$11,$90
    .byte $00,$80,$00,$04,$00,$09,$14,$00,$00,$42,$14,$30,$04,$11,$40,$32
    .byte $00,$80,$01,$83,$40,$85,$01,$2B,$50,$03,$01,$F1,$00,$14,$51,$8A
    .byte $04,$29,$14,$01,$40,$0C,$40,$11,$40,$10,$50,$28,$04,$68,$40,$B2
    .byte $45,$22,$00,$94,$40,$06,$05,$28,$40,$28,$01,$09,$00,$02,$40,$05
    .byte $50,$60,$00,$0C,$00,$20,$01,$44,$44,$8F,$00,$3E,$01,$0F,$40,$11
    .byte $54,$82,$44,$3C,$14,$65,$01,$2E,$55,$2E,$45,$80,$45,$4E,$10,$C5
    .byte $00,$F9,$51,$08,$01,$6D,$00,$51,$11,$40,$44,$19,$10,$20,$04,$10
    .byte $05,$06,$40,$80,$04,$24,$04,$C4,$00,$00,$40,$00,$00,$01,$00,$45
    .byte $04,$0A,$50,$02,$00,$02,$00,$00,$00,$ED,$10,$21,$40,$5E,$41,$C1
    .byte $41,$54,$01,$20,$41,$05,$40,$F4,$40,$04,$01,$86,$10,$D4,$05,$10
    .byte $11,$10,$44,$20,$05,$04,$15,$27,$44,$38,$45,$80,$04,$08,$11,$68
    .byte $01,$C4,$04,$02,$11,$01,$01,$80,$00,$00,$00,$12,$01,$00,$04,$44
    .byte $00,$20,$40,$00,$11,$20,$00,$43,$01,$E5,$06,$98,$04,$0F,$00,$34
    .byte $05,$0A,$01,$B6,$50,$AD,$14,$B4,$15,$17,$40,$86,$45,$F5,$51,$F8
    .byte $10,$64,$45,$01,$05,$30,$10,$14,$10,$00,$05,$16,$04,$11,$50,$84
    .byte $00,$00,$04,$01,$00,$14,$04,$01,$00,$02,$00,$C8,$04,$20,$10,$46
    .byte $00,$40,$00,$09,$10,$00,$40,$0D,$10,$96,$05,$C8,$00,$32,$04,$88
    .byte $01,$EB,$10,$44,$01,$DD,$41,$06,$00,$91,$44,$80,$10,$B1,$01,$81
    .byte $01,$46,$10,$82,$01,$28,$40,$04,$50,$43,$50,$6C,$40,$00,$40,$43
    .byte $40,$00,$05,$59,$00,$22,$41,$C0,$00,$80,$41,$04,$00,$84,$00,$4A
    .byte $41,$40,$14,$04,$00,$08,$04,$12,$04,$36,$55,$80,$15,$57,$01,$D2
    .byte $40,$19,$54,$58,$10,$61,$11,$0C,$11,$EA,$50,$90,$10,$8D,$11,$11
    .byte $04,$23,$00,$85,$45,$6C,$00,$05,$00,$00,$40,$80,$00,$C1,$41,$50
    .byte $01,$42,$40,$06,$01,$00,$10,$00,$00,$A2,$01,$18,$00,$10,$01,$30
    .byte $40,$0C,$00,$00,$00,$00,$00,$02,$00,$D4,$10,$83,$00,$A3,$54,$0C
    .byte $15,$80,$00,$95,$04,$30,$00,$41,$00,$2E,$50,$C8,$40,$70,$40,$60
    .byte $10,$C1,$00,$49,$01,$51,$05,$81,$54,$A9,$00,$48,$01,$A2,$00,$24
    .byte $01,$B1,$00,$52,$04,$00,$10,$02,$04,$67,$10,$B8,$00,$04,$00,$41
    .byte $00,$40,$10,$00,$40,$A2,$00,$01,$01,$D4,$10,$B9,$34,$FC,$54,$8B
    .byte $04,$6F,$45,$59,$10,$34,$40,$E6,$15,$82,$15,$13,$44,$22,$04,$58
    .byte $50,$45,$04,$47,$10,$72,$10,$1D,$05,$C3,$00,$C2,$40,$44,$05,$00
    .byte $44,$80,$01,$00,$00,$12,$44,$42,$10,$03,$04,$00,$00,$00,$00,$10
    .byte $00,$88,$00,$01,$54,$44,$01,$58,$00,$C4,$00,$D1,$44,$68,$00,$09
    .byte $41,$04,$40,$00,$00,$09,$01,$09,$44,$08,$10,$00,$10,$B8,$44,$63
    .byte $01,$88,$04,$80,$00,$28,$00,$00,$00,$28,$00,$80,$10,$10,$00,$08
    .byte $00,$42,$51,$C8,$00,$40,$00,$00,$40,$40,$14,$52,$01,$00,$00,$04
    .byte $40,$10,$00,$44,$10,$80,$40,$18,$41,$7A,$45,$7A,$40,$08,$11,$54
    .byte $04,$42,$45,$1E,$40,$02,$05,$A6,$15,$81,$17,$AD,$45,$31,$45,$48
    .byte $41,$90,$55,$E6,$04,$A4,$50,$89,$04,$88,$00,$90,$40,$08,$00,$04
    .byte $10,$84,$11,$00,$50,$88,$01,$08,$10,$40,$00,$09,$01,$01,$01,$00
    .byte $00,$82,$40,$00,$00,$16,$00,$80,$11,$6D,$45,$51,$00,$48,$10,$4C
    .byte $50,$15,$00,$0C,$40,$60,$05,$45,$44,$22,$10,$10,$00,$04,$41,$09
    .byte $00,$10,$11,$A6,$00,$10,$11,$08,$14,$09,$01,$B6,$01,$00,$04,$0E
    .byte $50,$02,$01,$00,$41,$76,$10,$10,$00,$00,$10,$72,$05,$A4,$05,$01
    .byte $10,$42,$11,$22,$00,$02,$00,$00,$10,$BC,$54,$F9,$11,$24,$14,$B0
    .byte $41,$70,$54,$0C,$31,$42,$54,$41,$11,$74,$41,$34,$00,$D3,$41,$42
    .byte $10,$42,$14,$1A,$15,$94,$11,$31,$00,$5C,$10,$21,$45,$44,$41,$8C
    .byte $11,$80,$00,$00,$00,$A8,$00,$09,$01,$00,$00,$10,$00,$B2,$00,$40
    .byte $01,$40,$04,$84,$44,$00,$01,$48,$04,$1C,$54,$80,$14,$04,$04,$09
    .byte $00,$13,$01,$40,$04,$9E,$00,$4B,$10,$81,$00,$26,$04,$56,$00,$48
    .byte $04,$44,$45,$22,$01,$80,$05,$50,$41,$0A,$54,$60,$44,$99,$01,$80
    .byte $40,$17,$10,$00,$00,$02,$01,$00,$01,$80,$10,$20,$00,$00,$00,$41
    .byte $14,$00,$45,$00,$10,$01,$01,$80,$00,$13,$04,$2E,$14,$05,$04,$C7
    .byte $50,$EA,$00,$C7,$55,$19,$05,$00,$40,$88,$10,$2A,$11,$10,$54,$A1
    .byte $50,$54,$10,$A8,$44,$10,$51,$54,$04,$44,$01,$00,$10,$04,$44,$0C
    .byte $40,$80,$00,$01,$00,$03,$01,$28,$10,$00,$00,$00,$00,$88,$00,$20
    .byte $00,$04,$44,$54,$40,$48,$10,$00,$00,$64,$40,$0A,$41,$0A,$40,$09
    .byte $50,$6B,$40,$C6,$04,$28,$04,$82,$04,$CB,$04,$E6,$44,$AC,$00,$84
    .byte $01,$43,$05,$3C,$14,$E8,$00,$49,$41,$18,$41,$80,$10,$25,$44,$53
    .byte $40,$C4,$00,$29,$00,$14,$10,$40,$01,$00,$00,$20,$00,$00,$04,$08
    .byte $00,$07,$00,$00,$00,$10,$04,$05,$00,$B9,$01,$AB,$00,$13,$11,$B5
    .byte $50,$5D,$10,$40,$51,$24,$11,$7F,$01,$D1,$41,$14,$11,$17,$15,$D9
    .byte $11,$09,$11,$09,$44,$94,$01,$01,$11
