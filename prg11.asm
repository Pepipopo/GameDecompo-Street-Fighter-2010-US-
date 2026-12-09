; ========================================================================
; PRG bank 11 (8 KB)  file offset $16010  runs at $A000-$BFFF
; ========================================================================
.segment "PRG11"

b11_dat_A000:
    sta $01
    lda $7B
    sec
    sbc $01
    sta $031D
    lda $7C
    sbc #$00
    sta $031C
    lda #$01
    sta $031E
    lda #$8D
    sta $031F
    lda #$00
    sta $0320
    jsr b11_sub_B21A
    lda $00
    beq $9FB3
    ldy #$01
    jmp b10_loc_9FA0

b11_sub_A02C:
    lda $7B
    clc
    adc #$20
    sta $7B
    tay
    lda $7C
    adc #$00
    sta $7C
    cmp #$27
    bne b11_loc_A04A
    cpy #$C0
    bcc b11_loc_A04A
    lda #$04
    sta $7B
    lda #$24
    sta $7C
b11_loc_A04A:
    rts

b11_sub_A04B:
    lda $1B
    bne b11_loc_A054
    lda $1A
    bne b11_loc_A054
    rts
b11_loc_A054:
    ldy #$00
    lda $72
    clc
    adc #$E6
    sta $72
    bcc b11_loc_A061
    ldy #$01
b11_loc_A061:
    tya
    jsr b11_sub_B531
    rts

b11_sub_A066:
    lda #$00
    sta $71
b11_loc_A06A:
    lda $39
    cmp #$07
    beq b11_loc_A073
    jsr b11_sub_A04B
b11_loc_A073:
    lda frame_counter
    and #$07
    bne b11_loc_A08A
    lda $71
    tax
    lda b11_dat_AFAE,x
    sta $037B
    inc $71
    lda $71
    cmp #$04
    beq b11_loc_A093
b11_loc_A08A:
    jsr b11_sub_A0BB
    jsr wait_frame
    jmp b11_loc_A06A
b11_loc_A093:
    rts

b11_sub_A094:
    lda #$04
    sta $71
b11_loc_A098:
    jsr b11_sub_A04B
    lda frame_counter
    and #$07
    bne b11_loc_A0B2
    lda $71
    tax
    lda b11_dat_AFAD,x
    sta $037B
    dec $71
    lda $71
    cmp #$FF
    beq b11_loc_A093
b11_loc_A0B2:
    jsr b11_sub_A0BB
    jsr wait_frame
    jmp b11_loc_A098

b11_sub_A0BB:
    lda #$1C
    sta $038A
    lda #$20
    sta $038B
    lda $80
    bne b11_loc_A0F4
    lda #$3C
    sta $80
    lda #$00
    sta $02
    lda $B0
    adc $17
    and #$03
    asl a
    asl a
    sta $01
b11_loc_A0DB:
    jsr b11_sub_A13B
    inc $81
    lda $81
    cmp #$09
    bne b11_loc_A0EA
    lda #$00
    sta $81
b11_loc_A0EA:
    inc $01
    inc $02
    lda $02
    cmp #$03
    bne b11_loc_A0DB
b11_loc_A0F4:
    dec $80
    jsr sub_C1E8
    ldx #$1F
    ldy #$00
    sty $03
b11_loc_A0FF:
    lda $0420,x
    bmi b11_loc_A108
b11_loc_A104:
    dex
    bpl b11_loc_A0FF
    rts
b11_loc_A108:
    jsr sub_E02F
    lda $0520,x
    cmp #$EF
    bcc b11_loc_A117
    lda #$00
    sta $0420,x
b11_loc_A117:
    ldy $03
    lda $0520,x
    sta $0200,y
    lda $0400,x
    sta $0201,y
    lda #$00
    sta $0202,y
    lda $04C0,x
    sta $0203,y
    inc $03
    inc $03
    inc $03
    inc $03
    bne b11_loc_A104
    rts

b11_sub_A13B:
    ldx #$1F
b11_loc_A13D:
    lda $0420,x
    bpl b11_loc_A146
    dex
    bpl b11_loc_A13D
    rts
b11_loc_A146:
    lda #$80
    sta $0420,x
    lda #$00
    sta $0520,x
    ldy $81
    lda b11_dat_A175,y
    sta $04C0,x
    ldy $01
    lda b11_dat_A17E,y
    sta $0400,x
    ldy #$00
    cmp #$6A
    beq b11_loc_A168
    ldy #$02
b11_loc_A168:
    lda b11_dat_A18E,y
    sta $05C0,x
    lda b11_dat_A18F,y
    sta $05A0,x
    rts
b11_dat_A175:
    .byte $10,$58,$D8,$98,$40,$F0,$28,$B8,$78
b11_dat_A17E:
    .byte $6A,$6F,$6F,$00,$6F,$6A,$6F,$00,$6F,$6F,$6A,$00,$6F,$6A,$6F,$00
b11_dat_A18E:
    .byte $FF
b11_dat_A18F:
    .byte $80,$FF,$CD
b11_loc_A192:
    jsr sub_C248
    jsr sub_C25C
    lda #$01
    sta $1C
    lda #$00
    sta $1B
    sta $1A
    sta $A6
    jsr sub_C1E8
    jsr b11_sub_AC9C
    jsr b11_sub_ACA8
    lda #$02
    jsr b11_sub_AD32
    lda #$00
    sta $0102
    jsr restore_mmc3_regs
    lda #$30
    sta $72
    jsr sub_C252
    jsr wait_frame
    jsr sub_C266
b11_loc_A1C7:
    ldx #$00
    jsr b11_sub_AC54
    jsr wait_frame
    lda $72
    bpl b11_loc_A1C7
    lda #$1C
    jsr b11_sub_AC4A
    lda #$30
    sta $038E
    lda #$2C
    sta $038F
    ldx planet
    lda b11_dat_AFEC,x
    asl a
    asl a
    asl a
    tax
    lda b11_dat_AFBC,x
    sta $0400
    inx
    lda b11_dat_AFBC,x
    sta $0420
    lda #$A0
    sta $0440
    inx
    lda b11_dat_AFBC,x
    sta $04C0
    sta $04C1
    sta $0601
    inx
    lda b11_dat_AFBC,x
    sta $0520
    sta $0521
    sta $0621
    inx
    lda b11_dat_AFBC,x
    sta $0580
    inx
    lda b11_dat_AFBC,x
    sta $05C0
    inx
    lda b11_dat_AFBC,x
    sta $72
    lda #$2D
    sta $0401
    lda #$80
    sta $0441
    sta $0421
    lda #$13
    jsr queue_sound
b11_loc_A23D:
    dec $72
    beq b11_loc_A25B
    ldx #$00
    jsr sub_DEBA
    lda $04C0
    sta $0600
    lda $0520
    sta $0620
    jsr sub_C0A0
    jsr wait_frame
    jmp b11_loc_A23D
b11_loc_A25B:
    ldx planet
    lda b11_dat_AFEC,x
    tax
    inx
    txa
    asl a
    asl a
    asl a
    tax
    lda b11_dat_AFBE,x
    sta $0601
    sta $04C1
    lda b11_dat_AFBF,x
    sta $0621
    sta $0521
    lda #$80
    sta $0421
    sta $0441
    lda #$00
    sta $0420
    sta $0440
    sta $0481
    sta $0461
    lda #$1D
    jsr queue_sound
    lda #$14
    sta $72
b11_loc_A298:
    dec $72
    beq b11_loc_A2A5
    jsr sub_C0A0
    jsr wait_frame
    jmp b11_loc_A298
b11_loc_A2A5:
    lda #$20
    sta $72
b11_loc_A2A9:
    jsr wait_frame
    dec $72
    beq b11_loc_A2B3
    jmp b11_loc_A2A9
b11_loc_A2B3:
    lda #$00
    sta $A6
    lda #$F0
    jsr queue_sound
    jsr wait_frame
    jsr sub_C248
    jsr sub_C25C
    rts
    .byte $20,$43,$C0,$A5,$12,$C9,$08,$D0,$05,$68,$68,$4C,$FC,$A6,$60,$20
    .byte $48,$C2,$20,$5C,$C2,$A9,$06,$85,$39,$A9,$01,$85,$1C,$85,$A6,$20
    .byte $45,$A6,$A2,$76,$8E,$04,$01,$E8,$8E,$05,$01,$20,$32,$C0,$A9,$25
    .byte $8D,$02,$01,$20,$32,$C0,$20,$E8,$C1,$20,$9C,$AC,$20,$A8,$AC,$A6
    .byte $A8,$BD,$EC,$AF,$0A,$0A,$AA,$BD,$3B,$B0,$20,$9C,$C1,$BD,$3C,$B0
    .byte $85,$75,$BD,$39,$B0,$30,$1A,$20,$32,$AD,$20,$52,$C2,$20,$C6,$A2
    .byte $20,$66,$C2,$A6,$A8,$BD,$EC,$AF,$0A,$0A,$AA,$BD,$3A,$B0,$20,$78
    .byte $AC,$A6,$A8,$BD,$EC,$AF,$0A,$AA,$BD,$4B,$A3,$85,$08,$BD,$4C,$A3
    .byte $85,$09,$6C,$08,$00,$55,$A3,$DB,$A3,$36,$A4,$53,$A4,$E8,$A4,$A9
    .byte $5A,$85,$72,$A9,$4C,$85,$03,$A9,$00,$85,$04,$20,$D9,$AC,$20,$C6
    .byte $A2,$C6,$72,$D0,$EE,$20,$8B,$AC,$A9,$1E,$85,$72,$20,$C6,$A2,$C6
    .byte $72,$D0,$F9,$A2,$06,$20,$DF,$A6,$A9,$20,$8D,$7B,$03,$A0,$01,$20
    .byte $24,$B1,$A5,$73,$C9,$05,$F0,$06,$20,$C6,$A2,$4C,$83,$A3,$A9,$01
    .byte $85,$73,$A5,$AC,$09,$01,$85,$AC,$A9,$03,$20,$4E,$AD,$20,$C6,$B7
    .byte $A9,$01,$85,$19,$A9,$20,$85,$72,$A9,$00,$85,$03,$A9,$08,$85,$04
    .byte $20,$D9,$AC,$C6,$72,$F0,$06,$20,$C6,$A2,$4C,$AE,$A3,$A9,$00,$85
    .byte $1B,$85,$1A,$A0,$01,$20,$24,$B1,$A5,$73,$30,$06,$20,$C6,$A2,$4C
    .byte $C9,$A3,$4C,$FC,$A6,$A9,$04,$20,$32,$AD,$20,$52,$C2,$20,$C6,$A2
    .byte $20,$66,$C2,$A0,$10,$A9,$80,$A2,$01,$20,$E3,$A6,$A9,$FF,$85,$72
    .byte $A9,$80,$85,$71,$A5,$72,$C9,$C3,$B0,$09,$A0,$01,$20,$24,$B1,$A5
    .byte $73,$30,$2A,$A5,$72,$F0,$20,$A5,$18,$85,$05,$A9,$13,$85,$03,$A9
    .byte $00,$85,$04,$20,$BB,$AC,$A5,$18,$C5,$05,$F0,$09,$E6,$71,$A5,$71
    .byte $A0,$10,$20,$7E,$A6,$C6,$72,$20,$C6,$A2,$4C,$FA,$A3,$4C,$FC,$A6
    .byte $A0,$01,$20,$24,$B1,$A5,$73,$30,$11,$A9,$19,$85,$03,$A9,$00,$85
    .byte $04,$20,$D9,$AC,$20,$C6,$A2,$4C,$36,$A4,$4C,$FC,$A6,$A9,$07,$20
    .byte $32,$AD,$A9,$70,$85,$1A,$A9,$F8,$8D,$FC,$02,$20,$52,$C2,$20,$C6
    .byte $A2,$20,$66,$C2,$A9,$03,$20,$B2,$AE,$A9,$0E,$85,$72,$A9,$00,$85
    .byte $03,$A9,$08,$85,$04,$20,$15,$AD,$20,$C6,$A2,$C6,$72,$D0,$EE,$A9
    .byte $00,$85,$1B,$85,$1A,$A9,$3C,$85,$72,$A9,$24,$20,$9C,$C1,$20,$C6
    .byte $A2,$C6,$72,$D0,$F9,$20,$8B,$AC,$A9,$1C,$85,$72,$20,$C6,$A2,$C6
    .byte $72,$D0,$F9,$20,$5C,$C2,$A9,$06,$20,$32,$AD,$A9,$00,$85,$1A,$A9
    .byte $01,$85,$A6,$20,$66,$C2,$A2,$03,$20,$DF,$A6,$A9,$90,$85,$72,$A0
    .byte $01,$20,$24,$B1,$A5,$73,$30,$17,$A5,$72,$F0,$0D,$C6,$72,$A9,$19
    .byte $85,$03,$A9,$00,$85,$04,$20,$F7,$AC,$20,$C6,$A2,$4C,$C5,$A4,$4C
    .byte $FC,$A6,$A0,$01,$20,$24,$B1,$A5,$73,$30,$06,$20,$C6,$A2,$4C,$E8
    .byte $A4,$E6,$73,$20,$8B,$AC,$A2,$09,$A9,$0A,$20,$34,$A6,$A9,$03,$20
    .byte $78,$AC,$A0,$01,$20,$24,$B1,$A5,$73,$30,$11,$A9,$4C,$85,$03,$A9
    .byte $00,$85,$04,$20,$15,$AD,$20,$C6,$A2,$4C,$08,$A5,$E6,$73,$20,$8B
    .byte $AC,$A2,$0A,$A9,$09,$20,$34,$A6,$A9,$28,$85,$1A,$A9,$01,$20,$78
    .byte $AC,$A0,$01,$20,$24,$B1,$A5,$73,$30,$11,$A9,$4C,$85,$03,$A9,$00
    .byte $85,$04,$20,$F7,$AC,$20,$C6,$A2,$4C,$37,$A5,$A9,$1C,$85,$72,$20
    .byte $C6,$A2,$C6,$72,$D0,$F9,$E6,$73,$20,$8B,$AC,$A2,$0B,$A9,$0B,$20
    .byte $34,$A6,$20,$58,$A6,$A9,$30,$85,$72,$20,$CA,$A6,$A2,$04,$20,$54
    .byte $AC,$20,$C6,$A2,$A5,$72,$10,$F1,$A0,$01,$20,$24,$B1,$A5,$73,$30
    .byte $06,$20,$C6,$A2,$4C,$7E,$A5,$A9,$3C,$85,$72,$C6,$72,$F0,$06,$20
    .byte $C6,$A2,$4C,$91,$A5,$E6,$73,$20,$8B,$AC,$20,$E8,$C1,$A2,$0C,$A9
    .byte $09,$20,$34,$A6,$A9,$70,$85,$1A,$A9,$01,$85,$71,$20,$78,$AC,$A0
    .byte $01,$20,$24,$B1,$A5,$73,$30,$06,$20,$C6,$A2,$4C,$B5,$A5,$E6,$73
    .byte $20,$8B,$AC,$A2,$0D,$A9,$08,$20,$34,$A6,$A9,$01,$20,$78,$AC,$A0
    .byte $01,$20,$24,$B1,$A5,$73,$30,$06,$20,$C6,$A2,$4C,$D5,$A5,$E6,$73
    .byte $20,$8B,$AC,$A2,$0E,$A9,$05,$20,$34,$A6,$A9,$01,$20,$B2,$AE,$A9
    .byte $01,$85,$19,$A9,$1F,$85,$72,$A9,$00,$85,$03,$A9,$08,$85,$04,$20
    .byte $BB,$AC,$20,$C6,$A2,$C6,$72,$D0,$EE,$A9,$00,$85,$18,$85,$19,$A5
    .byte $AC,$29,$FC,$85,$AC,$A0,$01,$20,$24,$B1,$A5,$73,$30,$06,$20,$C6
    .byte $A2,$4C,$1B,$A6,$A9,$16,$20,$9C,$C1,$E6,$73,$4C,$FC,$A6,$48,$20
    .byte $5C,$C2,$86,$75,$68,$20,$32,$AD,$20,$45,$A6,$20,$66,$C2,$60

; (not executed during recorded play)
b11_sub_A645:
    lda #$05
    sta $4D
    lda #$C0
    sta $4E
    lda #$00
    sta $7E
    sta $73
    lda #$08
    sta $78
    rts
    .byte $A2,$00,$A0,$00,$B9,$5D,$B0,$9D,$04,$02,$B9,$69,$B0,$9D,$07,$02
    .byte $B9,$75,$B0,$9D,$06,$02,$B9,$81,$B0,$9D,$05,$02,$E8,$E8,$E8,$E8
    .byte $C8,$C0,$0C,$D0,$DF,$60,$84,$00,$85,$01,$A2,$00,$A0,$00,$A5,$00
    .byte $9D,$04,$02,$B9,$4D,$B0,$9D,$05,$02,$A9,$01,$9D,$06,$02,$A5,$01
    .byte $9D,$07,$02,$A5,$01,$18,$69,$08,$85,$01,$C8,$98,$29,$03,$D0,$0E
    .byte $A5,$00,$18,$69,$08,$85,$00,$A5,$01,$38,$E9,$20,$85,$01,$E8,$E8
    .byte $E8,$E8,$C0,$10,$D0,$C8,$60,$A9,$13,$8D,$8E,$03,$A9,$3B,$8D,$8F
    .byte $03,$60,$A9,$37,$8D,$8A,$03,$A9,$17,$8D,$8B,$03,$A9,$30,$8D,$8E
    .byte $03,$A9,$2C,$8D,$8F,$03,$60,$A0,$10,$A9,$A0,$86,$71,$20,$7E,$A6
    .byte $A9,$30,$85,$72,$20,$BF,$A6,$A6,$71,$20,$54,$AC,$20,$43,$C0,$A5
    .byte $72,$10,$F1,$60,$A9,$3C,$85,$72,$20,$43,$C0,$C6,$72,$D0,$F9,$20
    .byte $8B,$AC,$20,$E8,$C1,$A9,$F0,$20,$9C,$C1,$A9,$00,$85,$A6,$20,$48
    .byte $C2,$20,$5C,$C2,$60,$20,$48,$C2,$20,$5C,$C2,$20,$E8,$C1,$20,$9C
    .byte $AC,$20,$A8,$AC,$A9,$06,$85,$39,$A9,$01,$85,$1C,$85,$A6,$A2,$7A
    .byte $8E,$02,$01,$A2,$77,$8E,$05,$01,$20,$32,$C0,$A9,$2C,$20,$9C,$C1
    .byte $20,$52,$C2,$A9,$3C,$20,$4A,$AC,$A2,$0F,$86,$75,$A9,$0E,$20,$32
    .byte $AD,$20,$45,$A6,$20,$43,$C0,$20,$66,$C2,$A9,$01,$20,$78,$AC,$A9
    .byte $3C,$20,$4A,$AC,$A0,$01,$20,$24,$B1,$A5,$73,$C9,$05,$F0,$06,$20
    .byte $43,$C0,$4C,$6C,$A7,$A9,$5A,$20,$4A,$AC,$A9,$01,$85,$73,$A0,$01
    .byte $20,$24,$B1,$A5,$73,$C9,$05,$F0,$09,$20,$60,$AA,$20,$43,$C0,$4C
    .byte $86,$A7,$A9,$01,$85,$73,$A9,$1C,$20,$4A,$AC,$A0,$01,$20,$24,$B1
    .byte $A5,$73,$30,$06,$20,$43,$C0,$4C,$A3,$A7,$A9,$1C,$20,$4A,$AC,$20
    .byte $8B,$AC,$20,$E8,$C1,$A9,$0F,$A2,$10,$20,$34,$A6,$A9,$02,$20,$78
    .byte $AC,$A0,$01,$20,$24,$B1,$A5,$73,$30,$06,$20,$43,$C0,$4C,$C9,$A7
    .byte $A9,$1C,$20,$4A,$AC,$20,$8B,$AC,$A9,$0E,$A2,$11,$20,$34,$A6,$A9
    .byte $01,$20,$78,$AC,$A9,$F6,$20,$9C,$C1,$A9,$28,$20,$4A,$AC,$A0,$01
    .byte $20,$24,$B1,$A5,$73,$30,$09,$20,$60,$AA,$20,$43,$C0,$4C,$F6,$A7
    .byte $A9,$00,$20,$9C,$C1,$A9,$16,$20,$9C,$C1,$A9,$1C,$20,$4A,$AC,$20
    .byte $8B,$AC,$20,$5C,$C2,$A9,$00,$85,$1C,$A9,$01,$85,$7F,$A9,$0E,$8D
    .byte $70,$03,$A2,$01,$8E,$00,$A0,$A9,$01,$20,$4E,$AD,$20,$C6,$B7,$A9
    .byte $01,$85,$1B,$A9,$00,$85,$A6,$85,$7F,$20,$52,$C2,$20,$43,$C0,$20
    .byte $66,$C2,$A9,$00,$20,$78,$AC,$A9,$1C,$20,$4A,$AC,$A2,$00,$8E,$02
    .byte $01,$A9,$21,$8D,$00,$04,$A9,$80,$8D,$20,$05,$8D,$20,$06,$A9,$FE
    .byte $8D,$C0,$04,$8D,$00,$06,$A9,$01,$8D,$40,$05,$8D,$41,$05,$A9,$07
    .byte $8D,$80,$05,$8D,$C0,$05,$A9,$30,$8D,$8E,$03,$A9,$2C,$8D,$8F,$03
    .byte $A9,$C0,$8D,$40,$04,$8D,$20,$04,$A9,$16,$20,$9C,$C1,$A2,$00,$20
    .byte $EE,$DF,$AD,$C0,$04,$C9,$80,$8D,$00,$06,$90,$09,$20,$A0,$C0,$20
    .byte $43,$C0,$4C,$95,$A8,$A9,$2D,$8D,$01,$04,$A9,$80,$8D,$41,$04,$8D
    .byte $21,$04,$AD,$C0,$04,$8D,$C1,$04,$8D,$01,$06,$AD,$20,$05,$8D,$21
    .byte $05,$8D,$21,$06,$A9,$01,$8D,$41,$05,$A9,$80,$8D,$00,$06,$A9,$22
    .byte $8D,$00,$04,$A2,$00,$20,$2F,$E0,$AD,$20,$05,$C9,$20,$8D,$20,$06
    .byte $90,$09,$20,$A0,$C0,$20,$43,$C0,$4C,$DB,$A8,$A9,$40,$8D,$20,$06
    .byte $A9,$FF,$8D,$C0,$05,$A9,$01,$85,$1B,$20,$A9,$AA,$A5,$1B,$D0,$F9
    .byte $A5,$1A,$D0,$F5,$A2,$00,$8E,$00,$A0,$A9,$06,$85,$1B,$20,$A9,$AA
    .byte $A5,$1B,$D0,$F9,$A9,$23,$8D,$01,$03,$A9,$C0,$8D,$02,$03,$A9,$20
    .byte $8D,$03,$03,$AA,$A9,$24,$9D,$04,$03,$CA,$10,$FA,$A9,$00,$8D,$24
    .byte $03,$A9,$1E,$85,$72,$20,$A9,$AA,$20,$92,$AA,$C6,$72,$D0,$F6,$A2
    .byte $0F,$A9,$0F,$9D,$78,$03,$CA,$10,$FA,$20,$5C,$C2,$A9,$01,$85,$1C
    .byte $A9,$10,$20,$32,$AD,$A9,$01,$8D,$00,$A0,$85,$1B,$A9,$00,$85,$1A
    .byte $85,$1C,$A5,$AC,$09,$02,$85,$AC,$A9,$00,$20,$B2,$AE,$20,$66,$C2
    .byte $20,$A9,$AA,$A5,$1B,$D0,$F9,$A5,$1A,$D0,$F5,$A9,$10,$8D,$00,$04
    .byte $A9,$EE,$8D,$20,$05,$8D,$20,$06,$A9,$40,$8D,$C0,$04,$8D,$00,$06
    .byte $A9,$00,$8D,$40,$05,$A9,$08,$8D,$C0,$05,$20,$CA,$A6,$A9,$80,$8D
    .byte $40,$04,$8D,$20,$04,$A9,$13,$20,$9C,$C1,$A2,$00,$20,$2F,$E0,$AD
    .byte $20,$05,$C9,$70,$90,$11,$8D,$20,$06,$A9,$00,$8D,$60,$04,$20,$A0
    .byte $C0,$20,$43,$C0,$4C,$B2,$A9,$A9,$3C,$20,$4A,$AC,$A9,$5A,$20,$4A
    .byte $AC,$A9,$70,$8D,$04,$01,$20,$32,$C0,$A9,$A8,$85,$00,$A2,$00,$A0
    .byte $00,$A9,$B0,$9D,$E0,$02,$A9,$02,$9D,$E2,$02,$A5,$00,$9D,$E3,$02
    .byte $18,$69,$08,$85,$00,$B9,$8D,$B0,$18,$69,$80,$9D,$E1,$02,$E8,$E8
    .byte $E8,$E8,$C8,$C0,$07,$D0,$DA,$A9,$20,$8D,$93,$03,$20,$43,$C0,$4C
    .byte $14,$AA,$60,$AD,$20,$04,$F0,$2C,$A2,$00,$20,$2F,$E0,$AD,$20,$05
    .byte $C9,$EE,$B0,$20,$8D,$20,$06,$20,$A0,$C0,$AD,$20,$05,$38,$E9,$04
    .byte $8D,$00,$02,$18,$69,$08,$8D,$04,$02,$A9,$1C,$8D,$01,$02,$A9,$2C
    .byte $8D,$05,$02,$60,$A9,$00,$8D,$20,$04,$8D,$40,$04,$8D,$C0,$05,$A9
    .byte $F8,$8D,$00,$02,$8D,$04,$02,$60,$A9,$38,$8D,$04,$02,$8D,$08,$02
    .byte $A9,$80,$8D,$07,$02,$18,$69,$08,$8D,$0B,$02,$A9,$02,$8D,$06,$02
    .byte $8D,$0A,$02,$A0,$01,$A5,$A5,$29,$08,$D0,$02,$A0,$04,$8C,$05,$02
    .byte $C8,$8C,$09,$02,$A9,$1C,$8D,$92,$03,$60,$AD,$02,$03,$38,$E9,$20
    .byte $8D,$02,$03,$AD,$01,$03,$E9,$00,$8D,$01,$03,$A9,$FF,$8D,$00,$03
    .byte $60,$A9,$00,$85,$03,$A9,$08,$85,$04,$20,$15,$AD,$A5,$1B,$20,$1B
    .byte $AA,$20,$43,$C0,$60,$20,$CB,$AB,$A2,$00,$A9,$09,$20,$9B,$AD,$A9
    .byte $0A,$20,$9B,$AD,$A9,$0B,$20,$9B,$AD,$A9,$FF,$8D,$00,$03,$A9,$00
    .byte $85,$18,$85,$1A,$85,$19,$85,$1B,$A5,$AC,$09,$01,$85,$AC,$20,$52
    .byte $C2,$20,$66,$C2,$A9,$0E,$20,$9C,$C1,$A9,$07,$20,$78,$AC,$A9,$80
    .byte $8D,$20,$04,$8D,$40,$04,$A9,$60,$8D,$C0,$04,$8D,$00,$06,$A2,$00
    .byte $86,$72,$BD,$8D,$AB,$8D,$20,$05,$8D,$20,$06,$A9,$2F,$8D,$00,$04
    .byte $A9,$FF,$85,$80,$20,$CA,$A6,$A5,$12,$29,$09,$F0,$29,$A5,$72,$F0
    .byte $0C,$20,$8B,$AC,$20,$E8,$C1,$20,$43,$C0,$4C,$80,$FF,$20,$E8,$C1
    .byte $A9,$16,$20,$9C,$C1,$20,$8B,$AC,$A9,$10,$20,$4A,$AC,$A9,$F0,$20
    .byte $9C,$C1,$20,$43,$C0,$60,$A5,$12,$29,$30,$F0,$0C,$A0,$00,$29,$10
    .byte $D0,$01,$C8,$84,$72,$4C,$6C,$AB,$A5,$12,$29,$04,$F0,$11,$A5,$72
    .byte $49,$01,$85,$72,$A4,$72,$B9,$8D,$AB,$8D,$20,$05,$8D,$20,$06,$20
    .byte $A0,$C0,$A5,$80,$F0,$09,$C6,$80,$D0,$05,$A9,$0F,$20,$9C,$C1,$20
    .byte $43,$C0,$4C,$1F,$AB,$7C,$94
b11_loc_AB8F:
    jsr b11_sub_ABCB
    ldx #$00
    lda #$0C
    jsr b11_sub_AD9B
    lda #$FF
    sta $0300
    jsr b11_sub_ABA2
    rts

b11_sub_ABA2:
    lda #$00
    sta $18
    sta $1A
    sta $19
    sta $1B
    lda ppuctrl_shadow
    ora #$01
    sta ppuctrl_shadow
    jsr sub_C252
    jsr sub_C266
    lda #$0E
    jsr queue_sound
    lda #$07
    jsr b11_sub_AC78
    lda #$FF
    jsr b11_sub_AC4A
    jsr b11_sub_AC8B
    rts

b11_sub_ABCB:
    jsr sub_C248
    jsr sub_C25C
    lda #$08
    sta ppuctrl_shadow
    sta PPUCTRL
    lda #$70
    sta $0100
    lda #$72
    sta $0101
    lda #$00
    sta $0102
    jsr restore_mmc3_regs
    lda #$24
    jsr b11_sub_ADE8
    lda #$27
    jsr b11_sub_AE62
    jsr sub_C1E8
    jsr b11_sub_AC9C
    jsr b11_sub_ACA8
    rts

b11_sub_ABFE:
    jsr sub_C248
    jsr sub_C25C
    lda #$08
    sta ppuctrl_shadow
    sta PPUCTRL
    lda #$00
    sta MMC3_MIRRORING
    sta $41
    sta $19
    sta $18
    sta $1B
    sta $1A
    sta $71
    sta $72
    lda #$01
    sta $1C
    lda #$00
    jsr b11_sub_AD32
    lda #$01
    sta $A6
    lda #$08
    sta $39
    jsr sub_C1E8
    jsr b11_sub_AC9C
    jsr b11_sub_ACA8
    lda #$0F
    sta $0388
    sta $037B
    sta $0385
    sta $0386
    sta $0387
    rts

b11_sub_AC4A:
    sta $72
b11_loc_AC4C:
    jsr wait_frame
    dec $72
    bne b11_loc_AC4C
    rts

b11_sub_AC54:
    lda frame_counter
    and #$07
    bne b11_loc_AC77
    txa
    jsr b11_sub_AEB2
    ldy #$1F
b11_loc_AC60:
    lda $0378,y
    sec
    sbc $72
    bpl b11_loc_AC6A
    lda #$0F
b11_loc_AC6A:
    sta $0378,y
    dey
    bpl b11_loc_AC60
    lda $72
    sec
    sbc #$10
    sta $72
b11_loc_AC77:
    rts

b11_sub_AC78:
    sta $71
    lda #$30
    sta $72
b11_loc_AC7E:
    ldx $71
    jsr b11_sub_AC54
    jsr wait_frame
    lda $72
    bpl b11_loc_AC7E
    rts

b11_sub_AC8B:
    lda #$00
    sta $2A
b11_loc_AC8F:
    jsr sub_D2A5
    jsr wait_frame
    lda $2A
    cmp #$04
    bne b11_loc_AC8F
    rts

b11_sub_AC9C:
    lda #$00
    tax
b11_loc_AC9F:
    sta $07C0,x
    inx
    cpx #$20
    bne b11_loc_AC9F
    rts

b11_sub_ACA8:
    ldx #$00
    txa
b11_loc_ACAB:
    sta $0400,x
    sta $0500,x
    sta $0600,x
    sta $0700,x
    inx
    bne b11_loc_ACAB
    rts

b11_sub_ACBB:
    lda $16
    clc
    adc $03
    sta $16
    lda $18
    adc $04
    sta $18
    lda $19
    adc #$00
    and #$01
    sta $19
    lda ppuctrl_shadow
    and #$FE
    ora $19
    sta ppuctrl_shadow
    rts
    .byte $A5,$16,$38,$E5,$03,$85,$16,$A5,$18,$E5,$04,$85,$18,$A5,$19,$E9
    .byte $00,$29,$01,$85,$19,$A5,$AC,$29,$FE,$05,$19,$85,$AC,$60,$A5,$17
    .byte $18,$65,$03,$85,$17,$A5,$1A,$65,$04,$85,$1A,$C9,$F0,$90,$0C,$A5
    .byte $1B,$69,$00,$85,$1B,$A5,$1A,$29,$0F,$85,$1A,$60,$A5,$17,$38,$E5
    .byte $03,$85,$17,$A5,$1A,$E5,$04,$85,$1A,$B0,$F0,$A5,$1B,$E9,$00,$85
    .byte $1B,$A5,$1A,$38,$E9,$10,$85,$1A,$60

b11_sub_AD32:
    ldx #$00
    stx MMC3_MIRRORING
    jsr b11_sub_AD4E
    jsr b11_sub_B7C6
    lda #$24
    jsr b11_sub_ADE8
    lda #$27
    jsr b11_sub_AE62
    lda ppuctrl_shadow
    and #$FC
    sta ppuctrl_shadow
    rts

b11_sub_AD4E:
    ldx #$00
    stx $18
    stx $19
    stx $1A
    stx $1B

b11_sub_AD58:
    asl a
    asl a
    tay
    lda b11_dat_AFF1,y
    sta $036C
    lda b11_dat_AFF3,y
    sta $0100
    lda b11_dat_AFF4,y
    sta $0101
    jsr restore_mmc3_regs
    lda b11_dat_AFF2,y
    jsr b11_sub_AEB2
    lda #$0A
    sta $A7
    rts

b11_sub_AD7B:
    ldx #$00
    stx $18
    stx $19
    stx MMC3_MIRRORING
    jsr b11_sub_AD58
    jsr b11_sub_B7C6
    lda #$24
    jsr b11_sub_ADE8
    lda #$27
    jsr b11_sub_AE62
    lda ppuctrl_shadow
    and #$FC
    sta ppuctrl_shadow
    rts

b11_sub_AD9B:
    pha
    and #$7F
    asl a
    tay
    lda b11_dat_AF93,y
    sta $08
    lda b11_dat_AF94,y
    sta $09
    ldy #$00
    lda ($08),y
    sta $0301,x
    iny
    inx
    lda ($08),y
    sta $0301,x
    iny
    inx
    lda ($08),y
    sta $0301,x
    sta $00
    iny
    inx
    pla
    bmi b11_loc_ADD7
b11_loc_ADC6:
    lda ($08),y
    sta $0301,x
    iny
    inx
    dec $00
    bne b11_loc_ADC6
    lda #$00
    sta $0301,x
    rts
b11_loc_ADD7:
    lda #$24
    sta $0301,x
    iny
    inx
    dec $00
    bne b11_loc_ADD7
    lda #$00
    sta $0301,x
    rts

b11_sub_ADE8:
    ldx PPUSTATUS
    pha
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
    bmi b11_loc_AE13
    ldx #$04
    ldy #$00
    pla
    sta PPUADDR
    lda #$00
    sta PPUADDR
    lda #$24
b11_loc_AE04:
    sta PPUDATA
    iny
    bne b11_loc_AE04
    dex
    bne b11_loc_AE04
    lda ppuctrl_shadow
    sta PPUCTRL
    rts
b11_loc_AE13:
    pla
    sta $0301
    lda #$00
    sta $0302
    lda #$40
    sta $0303
    tay
    ldx #$00
b11_loc_AE24:
    lda #$24
    sta $0304,x
    inx
    dey
    bne b11_loc_AE24
    lda #$00
    sta $0304,x
b11_loc_AE32:
    lda #$FF
    sta $0300
    jsr sub_C0A0
    jsr wait_frame
    lda $0302
    adc #$40
    sta $0302
    lda $0301
    pha
    adc #$00
    sta $0301
    pla
    and #$04
    sta $00
    lda $0301
    and #$04
    eor $00
    beq b11_loc_AE32
    lda ppuctrl_shadow
    sta PPUCTRL
    rts

b11_sub_AE62:
    ldx PPUSTATUS
    pha
    lda ppuctrl_shadow
    and #$FB
    sta PPUCTRL
    bmi b11_loc_AE83
    pla
    sta PPUADDR
    lda #$C0
    sta PPUADDR
    ldx #$40
    lda #$00
b11_loc_AE7C:
    sta PPUDATA
    dex
    bne b11_loc_AE7C
    rts
b11_loc_AE83:
    pla
    sta $0301
    lda #$C0
    sta $0302
    lda #$40
    sta $0303
    tay
    lda #$00
    tax
b11_loc_AE95:
    sta $0304,x
    inx
    dey
    bne b11_loc_AE95
    lda #$00
    sta $0304,x
    lda #$FF
    sta $0300
    jsr sub_C0A0
    jsr wait_frame
    lda ppuctrl_shadow
    sta PPUCTRL
    rts

b11_sub_AEB2:
    asl a
    tay
    lda b11_dat_B114,y
    sta $08
    lda b11_dat_B115,y
    sta $09
    ldy #$00
b11_loc_AEC0:
    lda ($08),y
    sta $0378,y
    iny
    cpy #$10
    bne b11_loc_AEC0
    rts
    .byte $24,$25,$14,$C0,$24,$0C,$0A,$19,$0C,$18,$16,$24,$1E,$8E,$1C,$8E
    .byte $0A,$8E,$8D,$12,$17,$0C,$8E,$24,$4A,$0B,$15,$12,$0C,$0E,$17,$1C
    .byte $0E,$0D,$24,$0B,$22,$24,$64,$18,$17,$12,$17,$1D,$0E,$17,$0D,$18
    .byte $24,$18,$0F,$24,$0A,$16,$0E,$1B,$12,$0C,$0A,$24,$12,$17,$0C,$8E
    .byte $22,$78,$02,$0A,$1F,$24,$A6,$13,$0A,$24,$15,$12,$1D,$1D,$15,$0E
    .byte $24,$0B,$0A,$0C,$14,$10,$1B,$18,$1E,$17,$0D,$24,$49,$0F,$1C,$1D
    .byte $1B,$0E,$0E,$1D,$24,$24,$0F,$12,$10,$11,$1D,$0E,$1B,$24,$8E,$04
    .byte $02,$00,$01,$00,$24,$C9,$0F,$1D,$11,$0E,$24,$0F,$12,$17,$0A,$15
    .byte $24,$0F,$12,$10,$11,$1D,$27,$A4,$16,$14,$0E,$17,$24,$11,$0A,$0D
    .byte $24,$17,$18,$24,$12,$17,$1D,$0E,$1B,$0E,$1C,$1D,$24,$12,$17,$24
    .byte $EB,$09,$10,$0A,$16,$0E,$24,$18,$1F,$0E,$1B,$25,$ED,$08,$0C,$18
    .byte $17,$1D,$12,$17,$1E,$0E,$26,$4D,$03,$0E,$17,$0D,$25,$CB,$09,$1D
    .byte $12,$16,$0E,$24,$18,$1F,$0E,$1B
b11_dat_AF93:
    .byte $CB
b11_dat_AF94:
    .byte $AE,$E2,$AE,$F0,$AE,$0B,$AF,$10,$AF,$26,$AF,$38,$AF,$3F,$AF,$51
    .byte $AF,$6A,$AF,$76,$AF,$81,$AF,$87,$AF
b11_dat_AFAD:
    .byte $0F
b11_dat_AFAE:
    .byte $00,$10,$20,$20
b11_dat_AFB2:
    .byte $24,$24,$14,$14,$14
b11_dat_AFB7:
    .byte $34,$34,$24,$14,$24
b11_dat_AFBC:
    .byte $2F,$C0
b11_dat_AFBE:
    .byte $F8
b11_dat_AFBF:
    .byte $AC,$04,$00,$34,$00,$2F,$80,$30,$AC,$04,$04,$1C,$00,$2F,$C0,$A0
    .byte $3C,$04,$FF,$14,$00,$2F,$80,$40,$54,$04,$FC,$10,$00,$2F,$80,$78
    .byte $94,$04,$02,$10,$00,$2F,$80,$C8,$74,$00,$00,$00,$00
b11_dat_AFEC:
    .byte $00,$03,$02,$01,$04
b11_dat_AFF1:
    .byte $11
b11_dat_AFF2:
    .byte $05
b11_dat_AFF3:
    .byte $58
b11_dat_AFF4:
    .byte $6E,$0F,$06,$74,$78,$00,$06,$74,$78,$01,$01,$74,$76,$02,$06,$74
    .byte $76,$03,$06,$74,$76,$09,$06,$7C,$76,$0A,$06,$7C,$76,$07,$06,$7A
    .byte $76,$04,$06,$74,$76,$08,$06,$7A,$76,$0C,$06,$74,$78,$0D,$04,$74
    .byte $44,$06,$01,$58,$76,$05,$06,$7A,$76,$0B,$06,$7C,$76,$10,$06,$7C
    .byte $78,$03,$06,$74,$76,$0A,$03,$01,$04,$FF,$01,$01,$05,$11,$01,$01
    .byte $06,$FF,$01,$01,$07,$08,$01,$2B,$08,$96,$97,$D6,$D7,$A6,$A7,$E6
    .byte $E7,$A0,$D8,$F6,$F7,$B0,$F2,$D5,$E9,$32,$32,$38,$3A,$38,$40,$42
    .byte $40,$49,$49,$51,$51,$84,$84,$7C,$84,$8C,$7C,$84,$8C,$80,$88,$80
    .byte $88,$00,$01,$01,$01,$41,$01,$01,$41,$01,$41,$01,$41,$10,$20,$11
    .byte $30,$11,$21,$01,$21,$31,$31,$32,$32,$1D,$11,$0E,$24,$0E,$17,$0D
    .byte $0F,$01,$1B,$20,$0F,$05,$16,$27,$0F,$08,$1A,$28,$0F,$13,$20,$30
    .byte $0F,$0C,$1C,$20,$0F,$1C,$2C,$37,$0F,$17,$27,$37,$0F,$2C,$27,$37
    .byte $0F,$0F,$0F,$20,$0F,$0F,$0F,$0F,$0F,$16,$27,$36,$0F,$0F,$0F,$0F
    .byte $0F,$1C,$2C,$20,$0F,$0B,$1B,$3C,$0F,$0C,$1C,$37,$0F,$0C,$1C,$27
    .byte $0F,$0C,$1C,$20,$0F,$15,$26,$36,$0F,$17,$27,$37,$0F,$17,$27,$37
b11_dat_B0E4:
    .byte $0F,$07,$25,$20,$0F,$12,$37,$26,$0F,$1C,$2C,$3C,$0F,$1C,$24,$34
    .byte $0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
    .byte $0F,$0F,$0F,$20,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F,$0F
b11_dat_B114:
    .byte $94
b11_dat_B115:
    .byte $B0,$A4,$B0,$B4,$B0,$C4,$B0,$D4,$B0,$E4,$B0,$F4,$B0,$04,$B1

; (not executed during recorded play)
b11_sub_B124:
    sty $00
    lda $73
    asl a
    tax
    lda b11_dat_B137,x
    sta $0A
    lda b11_dat_B138,x
    sta $0B
    jmp ($0A)
b11_dat_B137:
    .byte $44
b11_dat_B138:
    .byte $B1,$7F,$B1,$AA,$B2,$BB,$B2,$F0,$B2,$43,$B1,$60,$A5,$00,$0A,$0A
    .byte $AA,$BD,$22,$B3,$85,$7C,$BD,$23,$B3,$85,$7B,$BD,$24,$B3,$85,$79
    .byte $8D,$FF,$02,$BD,$25,$B3,$85,$7A,$8D,$FC,$02,$A9,$C4,$8D,$FD,$02
    .byte $A9,$02,$8D,$FE,$02,$A5,$75,$0A,$AA,$BD,$90,$92,$85,$76,$BD,$91
    .byte $92,$85,$77,$A9,$01,$85,$73,$A9,$20,$8D,$93,$03,$A0,$00,$B1,$76
    .byte $C9,$FF,$D0,$0C,$A9,$FF,$85,$73,$A9,$F8,$85,$7A,$8D,$FC,$02,$60
    .byte $C9,$FE,$F0,$03,$4C,$28,$B2,$A5,$00,$0A,$0A,$AA,$BD,$FC,$B2,$85
    .byte $7B,$BD,$FD,$B2,$85,$7C,$BD,$FE,$B2,$85,$79,$8D,$FF,$02,$BD,$FF
    .byte $B2,$85,$7A,$8D,$FC,$02,$E6,$78,$A5,$78,$C9,$0F,$90,$04,$A9,$00
    .byte $85,$78,$A6,$78,$A5,$7B,$18,$69,$40,$85,$7B,$A5,$7C,$69,$00,$85
    .byte $7C,$A5,$7A,$18,$69,$10,$C9,$E8,$90,$02,$A9,$D8,$85,$7A,$8D,$FC
    .byte $02,$CA,$D0,$E0,$A5,$7E,$F0,$26,$A9,$D8,$85,$7A,$8D,$FC,$02,$A5
    .byte $4E,$18,$69,$40,$85,$4E,$A5,$4D,$69,$00,$85,$4D,$C9,$07,$D0,$0E
    .byte $A5,$4E,$C9,$C0,$D0,$08,$A9,$04,$85,$4D,$A9,$00,$85,$4E,$A9,$03
    .byte $85,$73

b11_sub_B21A:
    lda $76
    clc
    adc #$01
    sta $76
    lda $77
    adc #$00
    sta $77
    rts
    .byte $C9,$FC,$D0,$0D,$A9,$8D,$8D,$04,$03,$A9,$24,$8D,$05,$03,$4C,$81
    .byte $B2,$C9,$FB,$D0,$08,$A9,$05,$85,$73,$20,$1A,$B2,$60,$C9,$FA,$D0
    .byte $08,$A9,$01,$85,$7E,$20,$1A,$B2,$60,$C9,$C3,$B0,$0B,$8D,$05,$03
    .byte $A9,$24,$8D,$04,$03,$4C,$81,$B2,$C9,$E6,$90,$04,$C9,$F0,$90,$0D
    .byte $29,$7F,$8D,$05,$03,$A9,$8C,$8D,$04,$03,$4C,$81,$B2,$29,$7F,$49
    .byte $30,$8D,$05,$03,$A9,$8B,$8D,$04,$03,$A5,$7B,$18,$69,$01,$85,$7B
    .byte $8D,$02,$03,$A5,$7C,$69,$00,$85,$7C,$8D,$01,$03,$A9,$82,$8D,$03
    .byte $03,$A9,$00,$8D,$06,$03,$20,$1A,$B2,$A9,$06,$85,$74,$A9,$02,$85
    .byte $73,$60,$C6,$74,$D0,$0C,$20,$2A,$B3,$A9,$FF,$8D,$00,$03,$A9,$01
    .byte $85,$73,$60,$A9,$00,$85,$01,$A0,$00,$A5,$78,$0A,$AA,$BD,$05,$B3
    .byte $18,$65,$01,$8D,$02,$03,$BD,$04,$B3,$69,$00,$8D,$01,$03,$A9,$18
    .byte $8D,$03,$03,$AA,$A9,$24,$99,$04,$03,$C8,$CA,$D0,$F9,$8E,$1C,$03
    .byte $A9,$FF,$8D,$00,$03,$E6,$73,$60,$A9,$20,$85,$01,$20,$BF,$B2,$A9
    .byte $01,$85,$73,$60,$AA,$24,$58,$30,$03,$24,$20,$08,$25,$C4,$26,$04
    .byte $26,$44,$26,$84,$26,$C4,$27,$04,$27,$44,$27,$84,$24,$04,$24,$44
    .byte $24,$84,$24,$C4,$25,$04,$25,$44,$25,$84,$24,$AA,$58,$30,$26,$03
    .byte $20,$88,$A5,$7A,$8D,$FC,$02,$A9,$C4,$8D,$FD,$02,$A9,$02,$8D,$FE
    .byte $02,$A5,$79,$18,$69,$08,$85,$79,$8D,$FF,$02,$60
b11_loc_B344:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B34C
    rts
b11_loc_B34C:
    clc
    lda $18
    pha
    adc $07
    sta $18
    sta $06
    pha
    lda $19
    adc #$00
    sta $19
    cmp $42
    bne b11_loc_B36A
    lda #$00
    sta $18
    sta $16
    pla
    pla
    rts
b11_loc_B36A:
    ldy $19
    iny
    sty $41
    lda $43
    bne b11_loc_B37F
    inc $43
    pla
    and #$0C
    lsr a
    lsr a
    tax
    pla
    jmp b11_loc_B396
b11_loc_B37F:
    lda $1C
    bne b11_loc_B3CC
    pla
    and #$0C
    lsr a
    lsr a
    tax
    pla
    and #$03
    clc
    adc $07
    lsr a
    lsr a
    beq b11_loc_B3CB
    jsr b11_sub_B5C6
b11_loc_B396:
    cpx #$00
    bne b11_loc_B3A4
    jsr b11_sub_B624
    jsr b11_sub_B5DC
    jsr b11_sub_B87D
    rts
b11_loc_B3A4:
    cpx #$01
    bne b11_loc_B3B7
    jsr b11_sub_B5BE
    jsr b11_sub_B624
    lda #$08
    jsr b11_sub_B5DE
    jsr b11_sub_B87D
    rts
b11_loc_B3B7:
    cpx #$02
    bne b11_loc_B3C2
    jsr b11_sub_B624
    jsr b11_sub_B87D
    rts
b11_loc_B3C2:
    jsr b11_sub_B5BE
    jsr b11_sub_B624
    jsr b11_sub_B87D
b11_loc_B3CB:
    rts
b11_loc_B3CC:
    pla
    and #$08
    tax
    pla
    and #$07
    clc
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B3CB
    jsr b11_sub_B5C6
    cpx #$00
    bne b11_loc_B3EC
    jsr b11_sub_B624
    jsr b11_sub_B5DC
    jsr b11_sub_B889
    rts
b11_loc_B3EC:
    jsr b11_sub_B624
    jsr b11_sub_B889
    rts
b11_loc_B3F3:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B3FB
    rts
b11_loc_B3FB:
    lda $43
    bne b11_loc_B400
    rts
b11_loc_B400:
    sec
    lda $18
    sta $06
    pha
    sbc $07
    sta $18
    pha
    php
    lda $19
    sbc #$00
    sta $19
    tay
    cmp #$FF
    bne b11_loc_B427
    lda $07
    adc $18
    sta $07
    lda #$00
    sta $18
    sta $16
    sta $19
    sta $43
b11_loc_B427:
    plp
    bcs b11_loc_B42B
    iny
b11_loc_B42B:
    sty $41
    lda $1C
    bne b11_loc_B481
    pla
    and #$0C
    lsr a
    lsr a
    clc
    adc #$01
    and #$03
    tax
    clc
    pla
    eor #$FF
    and #$03
    adc $07
    lsr a
    lsr a
    beq b11_loc_B480
    jsr b11_sub_B5C6
    cpx #$00
    bne b11_loc_B459
    jsr b11_sub_B624
    jsr b11_sub_B5DC
    jsr b11_sub_B8F4
    rts
b11_loc_B459:
    cpx #$01
    bne b11_loc_B46C
    jsr b11_sub_B5BE
    jsr b11_sub_B624
    lda #$08
    jsr b11_sub_B5DE
    jsr b11_sub_B8F4
    rts
b11_loc_B46C:
    cpx #$02
    bne b11_loc_B477
    jsr b11_sub_B624
    jsr b11_sub_B8F4
    rts
b11_loc_B477:
    jsr b11_sub_B5BE
    jsr b11_sub_B624
    jsr b11_sub_B8F4
b11_loc_B480:
    rts
b11_loc_B481:
    pla
    and #$08
    tax
    clc
    pla
    eor #$FF
    and #$07
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B480
    jsr b11_sub_B5C6
    cpx #$00
    bne b11_loc_B4A0
    jsr b11_sub_B624
    jsr b11_sub_B900
    rts
b11_loc_B4A0:
    jsr b11_sub_B624
    jsr b11_sub_B5DC
    jsr b11_sub_B900
    rts
b11_loc_B4AA:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B511
    clc
    lda $1A
    pha
    adc $07
    pha
    sta $1A
    cmp #$F0
    bcc b11_loc_B4CA
    lda $1B
    adc #$00
    sta $1B
    lda $1A
    and #$0F
    sta $1A
b11_loc_B4CA:
    lda $1B
    cmp $42
    bne b11_loc_B4DD
    lda #$00
    sta $1A
    sta $17
    sec
    lda $07
    sbc $1A
    sta $07
b11_loc_B4DD:
    pla
    and #$08
    tax
    pla
    and #$07
    clc
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B530
    cpx #$00
    bne b11_loc_B4FC
    jsr b11_sub_B677
    jsr b11_sub_B607
    jsr b11_sub_B88F
    jmp b11_sub_B502
b11_loc_B4FC:
    jsr b11_sub_B677
    jsr b11_sub_B88F

b11_sub_B502:
    inc $3C
    lda $3C
    cmp #$1E
    bne b11_loc_B530
    inc $41
    lda #$00
    sta $3C
    rts
b11_loc_B511:
    bne b11_loc_B530
    lda ppuctrl_shadow
    and #$02
    bne b11_loc_B530
    clc
    lda $1A
    adc $07
    sta $1A
    cmp #$F0
    bcc b11_loc_B530
    lda $1B
    adc #$00
    sta $1B
    lda #$00
    sta $1A
    sta $17
b11_loc_B530:
    rts

b11_sub_B531:
    sta $07
    lda $1C
    lsr a
    bcc b11_loc_B599
    sec
    lda $1A
    pha
    sbc $07
    sta $1A
    pha
    bcs b11_loc_B55D
    lda $1B
    sbc #$00
    sta $1B
    bpl b11_loc_B556
    lda #$00
    sta $17
    sta $1A
    sta $1B
    pla
    pla
    rts
b11_loc_B556:
    sec
    lda $1A
    sbc #$10
    sta $1A
b11_loc_B55D:
    pla
    and #$08
    tax
    clc
    pla
    eor #$FF
    and #$07
    adc $07
    lsr a
    lsr a
    lsr a
    beq b11_loc_B5BD
    cpx #$00
    bne b11_loc_B580
    dec $41
    jsr b11_sub_B677
    jsr b11_sub_B607
    jsr b11_sub_B906
    jmp b11_loc_B588
b11_loc_B580:
    dec $41
    jsr b11_sub_B677
    jsr b11_sub_B906
b11_loc_B588:
    inc $41
    dec $3C
    lda $3C
    cmp #$FF
    bne b11_loc_B5BD
    dec $41
    lda #$1D
    sta $3C
    rts
b11_loc_B599:
    bne b11_loc_B5BD
    sec
    lda $1A
    sbc $07
    sta $1A
    bcs b11_loc_B5BD
    lda $1B
    sbc #$00
    sta $1B
    bpl b11_loc_B5B6
    lda #$00
    sta $17
    sta $1A
    sta $1B
    beq b11_loc_B5BD
b11_loc_B5B6:
    lda $1A
    sec
    sbc #$10
    sta $1A
b11_loc_B5BD:
    rts

b11_sub_B5BE:
    lda $41
    clc
    adc #$04
    sta $41
    rts

b11_sub_B5C6:
    lda #$00
    sta $3C
    lda $06
    asl a
    rol $3C
    asl a
    rol $3C
    asl a
    rol $3C
    asl a
    rol $3C
    asl a
    rol $3C
    rts

b11_sub_B5DC:
    lda #$00

b11_sub_B5DE:
    ldx $40
    clc
    adc #$23
    sta $0346,x
    lda $3C
    lsr a
    lsr a
    ora #$C0
    sta $0347,x
    ldy #$CC
    lda $3C
    and #$02
    beq b11_loc_B5F9
    ldy #$33
b11_loc_B5F9:
    tya
    sta $0348,x
    lda $40
    eor #$0B
    sta $40
    inc $0345
    rts

b11_sub_B607:
    ldx $40
    lda #$23
    sta $0346,x
    lda $3C
    and #$1C
    asl a
    ora #$C0
    sta $0347,x
    ldy #$F0
    lda $3C
    and #$02
    beq b11_loc_B5F9
    ldy #$0F
    bne b11_loc_B5F9

b11_sub_B624:
    txa
    and #$01
    asl a
    asl a
    asl a
    eor #$20
    ldx $3E
    stx $03
    sta $0301,x
    lda $3C
    sta $0302,x
    lda $40
    sta $04
    lda $3C
    and #$1C
    lsr a
    lsr a
    sta $02
b11_loc_B644:
    jsr b11_sub_B73E
    lda $3C
    and #$02
    lsr a
    tay
    jsr b11_sub_B6C8
    lda $00
    pha
    iny
    iny
    jsr b11_sub_B6C8
    ldx $04
    pla
    ora $00
    sta $0349,x
    inc $04
    lda $02
    clc
    adc #$08
    sta $02
    and #$40
    beq b11_loc_B644
b11_loc_B66D:
    inc $0300
    lda $3E
    eor #$22
    sta $3E
    rts

b11_sub_B677:
    ldx $3E
    stx $03
    lda $40
    sta $04
    lda $3C
    pha
    and #$18
    lsr a
    lsr a
    lsr a
    ora #$20
    sta $0301,x
    pla
    and #$07
    asl a
    asl a
    asl a
    asl a
    asl a
    sta $0302,x
    lda $3C
    asl a
    and #$38
    sta $02
b11_loc_B69E:
    jsr b11_sub_B73E
    lda $3C
    and #$02
    tay
    jsr b11_sub_B6C8
    lda $00
    pha
    iny
    jsr b11_sub_B6C8
    pla
    ora $00
    sta $00
    ldx $04
    sta $0349,x
    inc $04
    lda $02
    inc $02
    eor $02
    and #$08
    beq b11_loc_B69E
    bne b11_loc_B66D

b11_sub_B6C8:
    tya
    pha
    lda ($0C),y
    tay
    ldx $03
    lda $1C
    lsr a
    lda $3C
    and #$01
    bne b11_loc_B6FA
    bcs b11_loc_B6EA
    lda b10_dat_8000,y
    sta $0303,x
    inx
    lda b10_dat_8200,y
    sta $0303,x
    jmp b11_loc_B719
b11_loc_B6EA:
    lda b10_dat_8000,y
    sta $0303,x
    inx
    lda b10_dat_8100,y
    sta $0303,x
    jmp b11_loc_B719
b11_loc_B6FA:
    bcs b11_loc_B70C
    lda b10_dat_8100,y
    sta $0303,x
    inx
    lda b10_dat_8300,y
    sta $0303,x
    jmp b11_loc_B719
b11_loc_B70C:
    lda b10_dat_8200,y
    sta $0303,x
    inx
    lda b10_dat_8300,y
    sta $0303,x
b11_loc_B719:
    inx
    stx $03
    lda b10_dat_8400,y
    and #$03
    sta $00
    pla
    tay
    sta $01
    and #$02
    beq b11_loc_B733
    asl $00
    asl $00
    asl $00
    asl $00
b11_loc_B733:
    lda $01
    and #$01
    beq b11_loc_B73D
    asl $00
    asl $00
b11_loc_B73D:
    rts

b11_sub_B73E:
    ldy $41
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    lda #$00
    sta $08
    lda $036C,y
    pha
    lsr a
    ror $08
    lsr a
    ror $08
    sta $09
    pla
    asl a
    asl a
    asl a
    clc
    adc #$00
    adc $08
    sta $08
    lda #$8D
    adc $09
    sta $09
    lda $08
    clc
    adc #$40
    sta $0A
    lda $09
    adc #$00
    sta $0B
    lda $02
    pha
    and #$07
    tax
    inx
    pla
    lsr a
    lsr a
    lsr a
    tay
    lda ($0A),y
    ldy #$85
b11_loc_B785:
    asl a
    dex
    bne b11_loc_B785
    bcc b11_loc_B78D
    ldy #$89
b11_loc_B78D:
    sty $0D
    ldy $02
    lda ($08),y
    sta $0C
    lda #$00
    asl $0C
    rol a
    asl $0C
    rol a
    clc
    adc $0D
    sta $0D
    rts
b11_loc_B7A3:
    lda prg_bank_8000
    pha
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b11_sub_B9F9
    pla
    sta prg_bank_8000
    jsr apply_prg_banks
    lda $0300
    beq b11_loc_B7BE
    jsr b11_sub_B861
b11_loc_B7BE:
    lda $0345
    beq b11_sub_B7C6
    jsr b11_sub_B861

b11_sub_B7C6:
    lda #$00
    sta $3C
    sta $3E
    sta $3D
    sta $3F
    sta $40
    sta $44
    lda $1C
    lsr a
    bcs b11_loc_B821
    lda $19
    sta $41
b11_loc_B7DD:
    ldx #$00
    jsr b11_sub_B624
    jsr b11_sub_B87D
    jsr b11_sub_B5DC
    jsr b11_sub_B861
    ldx #$00
    jsr b11_sub_B624
    jsr b11_sub_B87D
    jsr b11_sub_B861
    lda $3C
    bne b11_loc_B7DD
    lda $1C
    bne b11_loc_B837
    jsr b11_sub_B5BE
b11_loc_B801:
    ldx #$01
    jsr b11_sub_B624
    jsr b11_sub_B87D
    lda #$08
    jsr b11_sub_B5DE
    jsr b11_sub_B861
    ldx #$01
    jsr b11_sub_B624
    jsr b11_sub_B87D
    jsr b11_sub_B861
    lda $3C
    bne b11_loc_B801
    rts
b11_loc_B821:
    lda $1B
    sta $41
b11_loc_B825:
    jsr b11_sub_B838
    lda $3C
    cmp #$1C
    bne b11_loc_B825
    dec $41
    jsr b11_sub_B838
    lda #$1B
    sta $3C
b11_loc_B837:
    rts

b11_sub_B838:
    jsr b11_sub_B677
    jsr b11_sub_B88F
    jsr b11_sub_B607
    jsr b11_sub_B84A
    jsr b11_sub_B677
    jsr b11_sub_B88F

b11_sub_B84A:
    lda ppuctrl_shadow
    bpl b11_loc_B857
    jsr wait_frame
    jsr wait_frame
    jmp b11_loc_B85D
b11_loc_B857:
    jsr sub_C663
    jsr sub_C6B5
b11_loc_B85D:
    jsr b11_sub_B502
    rts

b11_sub_B861:
    lda ppuctrl_shadow
    bpl b11_loc_B86E
    jsr wait_frame
    jsr wait_frame
    jmp b11_loc_B874
b11_loc_B86E:
    jsr sub_C663
    jsr sub_C6B5
b11_loc_B874:
    inc $3C
    lda $3C
    and #$1F
    sta $3C
    rts

b11_sub_B87D:
    jsr b11_sub_B9F0
    lda $41
    and #$03
    sta $07
    jmp b11_loc_B896

b11_sub_B889:
    jsr b11_sub_B9F0
    jmp b11_loc_B892

b11_sub_B88F:
    jsr b11_sub_B9E7
b11_loc_B892:
    lda $41
    sta $07
b11_loc_B896:
    ldy $3B
    lda $3C
    and #$FE
    asl a
    asl a
    asl a
    sta $02
b11_loc_B8A1:
    lda $1C
    bne b11_loc_B8CC
    lda ($0A),y
    and #$03
    cmp $07
    bcc b11_loc_B8E8
    bne b11_loc_B8F3
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B8E8
    bne b11_loc_B8F3
    lda $41
    and #$04
    lsr a
    lsr a
    sta $01
    lda $07A0,y
    and #$0F
    cmp $01
    bne b11_loc_B8E8
    beq b11_loc_B8E0
b11_loc_B8CC:
    lda ($0A),y
    and #$0F
    cmp $07
    bcc b11_loc_B8E8
    bne b11_loc_B8F3
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B8E8
    bne b11_loc_B8F3
b11_loc_B8E0:
    lda $07C0,y
    bpl b11_loc_B8E8
    jsr b11_sub_B969
b11_loc_B8E8:
    iny
    sty $3A
    cpy #$20
    bne b11_loc_B8A1
    ldy #$1F
    sty $3A
b11_loc_B8F3:
    rts

b11_sub_B8F4:
    jsr b11_sub_B9F0
    lda $41
    and #$03
    sta $07
    jmp b11_loc_B90D

b11_sub_B900:
    jsr b11_sub_B9F0
    jmp b11_loc_B909

b11_sub_B906:
    jsr b11_sub_B9E7
b11_loc_B909:
    lda $41
    sta $07
b11_loc_B90D:
    ldy $3A
    lda $3C
    and #$FE
    asl a
    asl a
    asl a
    sta $02
b11_loc_B918:
    lda $1C
    bne b11_loc_B943
    lda ($0A),y
    and #$03
    cmp $07
    bcc b11_loc_B968
    bne b11_loc_B95F
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B968
    bne b11_loc_B95F
    lda $41
    and #$04
    lsr a
    lsr a
    sta $01
    lda $07A0,y
    and #$0F
    cmp $01
    bne b11_loc_B95F
    beq b11_loc_B957
b11_loc_B943:
    lda ($0A),y
    and #$0F
    cmp $07
    bcc b11_loc_B968
    bne b11_loc_B95F
    lda ($0A),y
    and #$F0
    cmp $02
    bcc b11_loc_B968
    bne b11_loc_B95F
b11_loc_B957:
    lda $07C0,y
    bpl b11_loc_B95F
    jsr b11_sub_B969
b11_loc_B95F:
    dey
    sty $3B
    bpl b11_loc_B918
    ldy #$00
    sty $3B
b11_loc_B968:
    rts

b11_sub_B969:
    lda planet
    asl a
    asl a
    asl a
    sta $01
    tya
    pha
    lda $07C0,y
    and #$0F
    clc
    adc $01
    tay
    lda b11_dat_BA89,y
    sta $00
    pla
    tay
    lda $3E
    eor #$22
    sta $06
    lda $1C
    and #$01
    eor #$01
    clc
    adc #$01
    sta $04
    lda $3C
    and #$01
    sta $05
    sta $03
    ldx $0780,y
    lda $1C
    and #$01
    bne b11_loc_B9A9
    sta $03
    ldx $07A0,y
b11_loc_B9A9:
    txa
    lsr a
    lsr a
    lsr a
    adc $06
    tax
    lda area
    cmp #$0F
    beq b11_loc_B9C6
    lda $00
    sec
    sbc $03
    sbc $05
    sta $0303,x
    sbc $04
    sta $0304,x
    rts
b11_loc_B9C6:
    lda $3C
    and #$01
    bne b11_loc_B9D8
    lda $00
    sta $0303,x
    clc
    adc #$10
    sta $0304,x
    rts
b11_loc_B9D8:
    clc
    lda $00
    adc #$01
    sta $0303,x
    clc
    adc #$10
    sta $0304,x
    rts

b11_sub_B9E7:
    lda #$A0
    sta $0A
    lda #$07
    sta $0B
    rts

b11_sub_B9F0:
    lda #$80
    sta $0A
    lda #$07
    sta $0B
    rts

b11_sub_B9F9:
    lda #$00
    sta $08
    lda stage_in_planet
    lsr a
    ror $08
    lsr a
    ror $08
    clc
    lda #$00
    adc $08
    sta $08
    lda #$9D
    adc #$00
    sta $09
    lda $08
    adc #$20
    sta $0A
    lda $09
    adc #$00
    sta $0B
    ldy #$00
b11_loc_BA20:
    lda ($0A),y
    pha
    and #$F0
    sta $0780,y
    pla
    and #$0F
    asl a
    asl a
    asl a
    asl a
    sta $07A0,y
    lda ($08),y
    pha
    and #$80
    sta $00
    pla
    pha
    and #$70
    lsr a
    lsr a
    lsr a
    lsr a
    sta $07C0,y
    ora $00
    sta $07C0,y
    pla
    and #$0F
    sta $00
    lda $1C
    lsr a
    bcc b11_loc_BA5E
    lda $07A0,y
    ora $00
    sta $07A0,y
    jmp b11_loc_BA83
b11_loc_BA5E:
    beq b11_loc_BA6B
    lda $0780,y
    ora $00
    sta $0780,y
    jmp b11_loc_BA83
b11_loc_BA6B:
    lda $00
    and #$03
    ora $0780,y
    sta $0780,y
    lda $00
    and #$04
    beq b11_loc_BA83
    lda $07A0,y
    ora #$01
    sta $07A0,y
b11_loc_BA83:
    iny
    cpy #$20
    bne b11_loc_BA20
    rts
b11_dat_BA89:
    .byte $7F,$00,$00,$00,$00,$00,$00,$00,$7F,$7B,$FF,$00,$00,$00,$00,$00
    .byte $7F,$FF,$00,$00,$00,$00,$00,$00,$7F,$A5,$85,$95,$EE,$8E,$AE,$CE
    .byte $FF,$FB,$F7,$F3,$EF,$EB,$DF,$00,$00,$00,$00,$00,$00,$00,$00,$00
b11_loc_BAB9:
    ldx #$01
b11_loc_BABB:
    lda $48,x
    bne b11_loc_BAC5
    jsr b11_sub_BACB
    jmp b11_loc_BAC7
b11_loc_BAC5:
    dec $48,x
b11_loc_BAC7:
    dex
    bpl b11_loc_BABB
    rts

b11_sub_BACB:
    stx $00
    lda stage_in_planet
    asl a
    clc
    adc $00
    tay
    lda b10_dat_9F9C,y
    tay
    lda b10_loc_9FA0+4,y
    beq b11_loc_BB07
    inc $46,x
    lda $46,x
    cmp b10_loc_9FA0+4,y
    bcc b11_loc_BAEA
    lda #$00
    sta $46,x
b11_loc_BAEA:
    lda $46,x
    asl a
    sta $01
    tya
    clc
    adc $01
    tay
    lda b10_dat_9FA5,y
    sta $48
    iny
    lda b10_dat_9FA5,y
    sta $0100,x
    txa
    pha
    jsr restore_mmc3_regs
    pla
    tax
b11_loc_BB07:
    rts
    .byte $BA,$DF,$AF,$FB,$EF,$FF,$FB,$FF,$E2,$FF,$FA,$FF,$AB,$F7,$6E,$BF
    .byte $8B,$FF,$FA,$FF,$FA,$FF,$AE,$EF,$B9,$FF,$AF,$FF,$7E,$FF,$BF,$FE
    .byte $EF,$FF,$FB,$FF,$AA,$FF,$FB,$FF,$B7,$FF,$AB,$FF,$8E,$FF,$AB,$DF
    .byte $B2,$FF,$AE,$FB,$AA,$FF,$BA,$FE,$AA,$F7,$AE,$FB,$2A,$FB,$0E,$FF
    .byte $EF,$FF,$BB,$FF,$EC,$FF,$EE,$FF,$E2,$FF,$AE,$EF,$CA,$DF,$BE,$FF
    .byte $AB,$7F,$EA,$DF,$FA,$FF,$FB,$FF,$BF,$F7,$FE,$FF,$BF,$FF,$EF,$EF
    .byte $BA,$FF,$BF,$FF,$AF,$FF,$AF,$DF,$FB,$FF,$FA,$7F,$FB,$FF,$BD,$EF
    .byte $FF,$FF,$BB,$FF,$BE,$FF,$AB,$FF,$E8,$7F,$BE,$FF,$EB,$FF,$FD,$B7
    .byte $EF,$FF,$BA,$7F,$AA,$FF,$4F,$FF,$AA,$FD,$CE,$FF,$AE,$DF,$AA,$FF
    .byte $EE,$FF,$EE,$FF,$BE,$FF,$AB,$7E,$CB,$FF,$FB,$FF,$FD,$FF,$AE,$FF
    .byte $FF,$FF,$BC,$FF,$BA,$FF,$BB,$FF,$A3,$FF,$FA,$FF,$EF,$FD,$BA,$FF
    .byte $FE,$FF,$FE,$FF,$CE,$FF,$AA,$FF,$EF,$FF,$BE,$FF,$AB,$7F,$EB,$F7
    .byte $BF,$FF,$BF,$FF,$2B,$FF,$EA,$FF,$BA,$FF,$FA,$FF,$FB,$FF,$AE,$FF
    .byte $BF,$FE,$EF,$FF,$EB,$FF,$EF,$FF,$EB,$DF,$BF,$FF,$EB,$EF,$AB,$BF
    .byte $AF,$FF,$EA,$FF,$BE,$FF,$AB,$FF,$2A,$FF,$3B,$FF,$AA,$FF,$AF,$FF
    .byte $FB,$EF,$AF,$F7,$FA,$B7,$AA,$B9,$EF,$55,$77,$55,$5F,$5D,$7F,$15
    .byte $0D,$51,$79,$51,$FE,$95,$FF,$55,$FF,$D5,$FF,$D5,$AF,$55,$FD,$50
    .byte $EB,$55,$EF,$55,$FF,$51,$9B,$53,$07,$54,$12,$D4,$8F,$10,$CD,$41
    .byte $02,$11,$81,$00,$B4,$00,$18,$01,$22,$04,$02,$54,$00,$01,$01,$50
    .byte $94,$00,$41,$00,$01,$00,$20,$00,$09,$10,$3F,$59,$8B,$01,$E8,$00
    .byte $FA,$01,$D9,$18,$9C,$81,$B0,$44,$86,$41,$20,$11,$28,$10,$D2,$D0
    .byte $1D,$04,$A6,$44,$C0,$14,$42,$10,$40,$54,$13,$54,$24,$14,$0C,$04
    .byte $22,$05,$40,$58,$45,$00,$AC,$04,$40,$14,$08,$00,$03,$00,$60,$10
    .byte $81,$14,$00,$04,$00,$00,$81,$00,$E7,$D4,$7D,$74,$CF,$51,$C1,$11
    .byte $DB,$55,$76,$06,$BF,$05,$B9,$44,$AF,$1D,$F1,$51,$7D,$45,$BE,$C5
    .byte $5E,$84,$DC,$10,$DC,$E4,$0F,$39,$29,$10,$51,$14,$C0,$40,$20,$00
    .byte $8A,$00,$23,$00,$10,$00,$41,$00,$41,$04,$08,$04,$10,$00,$02,$04
    .byte $10,$04,$08,$40,$08,$00,$00,$04,$88,$00,$50,$04,$69,$05,$09,$04
    .byte $8A,$01,$2A,$44,$24,$40,$00,$01,$20,$00,$00,$01,$E9,$55,$38,$01
    .byte $48,$00,$C0,$40,$82,$09,$87,$01,$0C,$44,$9C,$41,$02,$00,$E4,$01
    .byte $26,$50,$40,$00,$04,$00,$C0,$10,$02,$00,$74,$40,$20,$01,$80,$40
    .byte $80,$04,$04,$00,$04,$11,$02,$10,$37,$15,$7E,$15,$19,$15,$7C,$55
    .byte $7D,$53,$C9,$14,$75,$50,$F8,$35,$3F,$57,$9B,$54,$BF,$55,$DE,$55
    .byte $35,$5C,$CA,$44,$FF,$51,$5F,$55,$18,$04,$40,$44,$04,$14,$D0,$55
    .byte $2C,$00,$90,$44,$A5,$00,$21,$04,$00,$01,$84,$04,$00,$01,$08,$40
    .byte $00,$10,$24,$40,$9C,$00,$00,$50,$A2,$55,$FF,$41,$4E,$44,$C3,$41
    .byte $10,$00,$95,$54,$79,$14,$9C,$05,$25,$03,$36,$10,$0A,$48,$F2,$08
    .byte $EE,$74,$04,$38,$70,$04,$5C,$00,$64,$40,$41,$01,$24,$01,$20,$00
    .byte $00,$40,$20,$04,$88,$10,$82,$44,$C8,$01,$B4,$44,$80,$05,$21,$00
    .byte $11,$04,$00,$00,$00,$40,$50,$01,$DB,$50,$0E,$F5,$CB,$05,$CD,$01
    .byte $D1,$15,$F3,$44,$47,$41,$FD,$55,$E7,$75,$E8,$75,$E3,$C4,$DA,$14
    .byte $15,$41,$CC,$50,$DF,$04,$0B,$48,$20,$01,$26,$40,$62,$10,$20,$10
    .byte $C2,$00,$C0,$40,$10,$01,$05,$50,$23,$05,$02,$00,$00,$40,$00,$05
    .byte $02,$04,$02,$04,$00,$11,$04,$00,$29,$40,$34,$50,$05,$01,$32,$04
    .byte $88,$11,$03,$40,$33,$02,$20,$10,$48,$00,$65,$00,$F0,$04,$00,$04
    .byte $08,$00,$01,$40,$8B,$01,$C4,$00,$00,$00,$59,$00,$08,$14,$42,$01
    .byte $57,$00,$4E,$01,$0D,$14,$10,$40,$08,$04,$01,$04,$20,$51,$00,$00
    .byte $00,$00,$00,$11,$00,$00,$30,$00,$3E,$57,$66,$15,$B8,$1D,$F5,$54
    .byte $DC,$45,$FD,$63,$3A,$44,$FB,$5D,$FF,$55,$BF,$50,$FF,$D5,$59,$55
    .byte $DF,$51,$EB,$17,$F6,$45,$FF,$54,$13,$45,$27,$51,$93,$C5,$60,$44
    .byte $D2,$14,$25,$01,$56,$44,$10,$80,$C0,$00,$03,$05,$00,$00,$08,$00
    .byte $01,$10,$04,$00,$30,$54,$00,$00,$20,$11,$7D,$05,$46,$50,$75,$41
    .byte $90,$01,$A4,$01,$A6,$00,$49,$10,$E0,$10,$2B,$14,$C0,$41,$E2,$10
    .byte $47,$00,$DE,$65,$B6,$95,$3D,$55,$00,$14,$04,$04,$16,$00,$00,$44
    .byte $16,$04,$80,$01,$00,$41,$09,$00,$01,$00,$80,$01,$10,$11,$48,$00
    .byte $10,$00,$04,$40,$00,$00,$30,$00,$B7,$10,$2C,$45,$69,$DD,$7E,$14
    .byte $BF,$51,$EF,$5D,$2D,$05,$F9,$55,$E5,$44,$F9,$05,$69,$54,$7F,$15
    .byte $FD,$10,$FE,$71,$CB,$11,$BA,$1C,$20,$00,$04,$00,$80,$18,$19,$61
    .byte $09,$40,$86,$01,$08,$00,$05,$00,$10,$00,$21,$00,$01,$10,$00,$00
    .byte $48,$50,$00,$00,$00,$00,$88,$00,$38,$10,$8C,$50,$0B,$60,$44,$51
    .byte $44,$04,$81,$40,$24,$80,$10,$05,$24,$00,$A2,$00,$02,$44,$6A,$00
    .byte $01,$00,$08,$55,$02,$40,$D2,$01,$41,$44,$64,$00,$98,$00,$45,$01
    .byte $4A,$40,$02,$05,$A0,$01,$42,$01,$48,$01,$45,$10,$04,$40,$00,$10
    .byte $04,$00,$01,$00,$00,$00,$00,$00,$EF,$1D,$7C,$14,$FF,$4D,$64,$E0
    .byte $EB,$07,$CA,$47,$3B,$15,$FF,$79,$BF,$55,$FD,$84,$7F,$C5,$A8,$15
    .byte $AE,$55,$B4,$45,$F3,$55,$D2,$05,$38,$04,$40,$00,$A1,$20,$C1,$10
    .byte $02,$01,$05,$04,$2D,$05,$04,$10,$03,$05,$0B,$04,$15,$00,$88,$00
    .byte $09,$00,$0C,$00,$89,$00,$01,$00,$A4,$40,$AF,$51,$48,$40,$4D,$54
    .byte $23,$51,$C8,$01,$97,$14,$84,$46,$93,$50,$87,$05,$A1,$40,$72,$11
    .byte $3E,$50,$0A,$01,$D4,$10,$1B,$45,$2C,$00,$2C,$51,$00,$41,$84,$15
    .byte $04,$14,$28,$00,$10,$00,$6A,$00,$03,$40,$82,$10,$24,$00,$0C,$40
    .byte $00,$10,$00,$00,$41,$00,$88,$00,$D8,$C0,$FB,$61,$43,$58,$25,$91
    .byte $3B,$01,$EF,$55,$F8,$44,$EF,$11,$EA,$14,$CC,$11,$53,$00,$EC,$54
    .byte $24,$44,$72,$51,$1B,$D4,$3D,$14,$1F,$10,$15,$51,$C8,$05,$19,$00
    .byte $04,$00,$0C,$05,$00,$00,$01,$00,$50,$00,$00,$00,$36,$00,$20,$10
    .byte $00,$00,$00,$00,$80,$00,$21,$00,$02,$14,$91,$00,$78,$14,$01,$10
    .byte $01,$15,$34,$00,$00,$00,$D5,$00,$44,$00,$C4,$00,$00,$00,$19,$01
    .byte $00,$04,$C2,$10,$24,$00,$18,$4C,$BE,$B5,$4C,$24,$B6,$4C,$7D,$B8
    .byte $4C,$DC,$B5,$4C,$DE,$B5

b11_sub_BFEE:
    jmp b11_loc_BAB9

b11_sub_BFF1:
    jmp b11_loc_B7A3

b11_sub_BFF4:
    jmp b11_sub_B531

b11_sub_BFF7:
    jmp b11_loc_B4AA

b11_sub_BFFA:
    jmp b11_loc_B3F3

b11_sub_BFFD:
    jmp b11_loc_B344
