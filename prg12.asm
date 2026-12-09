; ========================================================================
; PRG bank 12 (8 KB)  file offset $18010  runs at $8000-$9FFF
; ========================================================================
.segment "PRG12"

b12_loc_8000:
    lda #$08
    sta ppuctrl_shadow
    jsr sub_C11A
    lda #$00
    sta $B4
    sta $B3
b12_loc_800D:
    lda #$04
    sta lives
    lda #$0A
    sta $B1
b12_loc_8015:
    lda #$08
    sta ppuctrl_shadow
    ldx stage_step
    lda stage_order_table,x
    php
    and #$7F
    sta area
    pha
    and #$03
    sta stage_in_planet
    pla
    lsr a
    lsr a
    sta planet
    plp
    bpl b12_loc_8037
    jsr sub_C123
    lda #$0A
    sta $B1
b12_loc_8037:
    jsr sub_C165
b12_loc_803A:
    jsr sub_C1E8
    lda #$00
    sta $B8
    ldx stage_step
    lda b12_dat_8214,x
    pha
    and #$0F
    sta $B9
    pla
    lsr a
    lsr a
    lsr a
    lsr a
    sta $BA
    jsr sub_CFCB
    jsr sub_CFD4
b12_loc_8058:
    jsr b12_sub_819F
    ldx stage_step
    cpx #$1E
    beq b12_loc_8067
    lda b12_dat_81F4,x
    jsr queue_sound
b12_loc_8067:
    jsr sub_CA02
    jsr b12_sub_9184
    lda #$00
    sta $5D
    sta $5E
    lda $6A
    bne b12_loc_807A
    jsr sub_C172
b12_loc_807A:
    jsr b13_sub_BA5B
    jsr b12_sub_8239
    lda pad1_pressed
    and #$08
    beq b12_loc_809F
    lda $2B
    bmi b12_loc_809F
    eor #$01
    sta $2B
    and #$01
    beq b12_loc_809A
    lda #$F3
    jsr queue_sound
    jmp b12_loc_809F
b12_loc_809A:
    lda #$F4
    jsr queue_sound
b12_loc_809F:
    lda $2B
    bne b12_loc_80AC
    jsr sub_E3FC
    jsr sub_E5F1
    jsr sub_C1F3
b12_loc_80AC:
    jsr sub_C085
    jsr sub_C0A6
    jsr sub_C067
    lda $2B
    bpl b12_loc_80C4
    cmp #$FF
    beq b12_loc_810B
    cmp #$FE
    bne b12_loc_80C4
    jmp b12_loc_8146
b12_loc_80C4:
    lda $70
    bmi b12_loc_80CB
    jmp b12_loc_8067
b12_loc_80CB:
    inc $2B
    lda #$00
    sta $2A
    jsr b12_sub_8172
    lda #$08
    sta ppuctrl_shadow
    jsr sub_C1E8
    lda stage_in_planet
    cmp #$02
    bne b12_loc_80E9
    inc stage_step
    inc area
    inc stage_in_planet
    bne b12_loc_80EF
b12_loc_80E9:
    dec stage_in_planet
    dec stage_step
    dec area
b12_loc_80EF:
    jsr sub_CFCB
    lda stage_in_planet
    cmp #$02
    bne b12_loc_8105
    lda $04C0
    ora #$02
    sta $04C0
    lda #$80
    sta $0520
b12_loc_8105:
    jsr sub_CFD4
    jmp b12_loc_8058
b12_loc_810B:
    lda #$28
    jsr queue_sound
    lda #$00
    sta $B2
    sta $B3
    sta $B4
    sta $2A
b12_loc_811A:
    jsr b12_sub_81C9
    dec $2A
    bne b12_loc_811A
    jsr b12_sub_8172
    lda $B8
    ora $B9
    ora $BA
    bne b12_loc_8132
    jsr sub_C147
    jsr b12_sub_8186
b12_loc_8132:
    lda #$0A
    sta $B1
    dec lives
    bpl b12_loc_8143
    jsr sub_C13E
    jsr b12_sub_8186
    jmp b12_loc_800D
b12_loc_8143:
    jmp b12_loc_803A
b12_loc_8146:
    lda #$00
    sta $2A
    jsr b12_sub_8172
    ldx stage_step
    cpx #$19
    bne b12_loc_8156
    inc stage_step
    inx
b12_loc_8156:
    lda b12_dat_81D4,x
    bpl b12_loc_8168
    cmp #$FF
    bne b12_loc_8165
    jsr sub_C135
    jmp reset
b12_loc_8165:
    jsr sub_C12C
b12_loc_8168:
    inc stage_step
    lda #$00
    sta $0102
    jmp b12_loc_8015

b12_sub_8172:
    jsr sub_D2A5
    jsr b12_sub_81C9
    lda $2A
    cmp #$04
    bne b12_sub_8172
    lda #$F0
    jsr queue_sound
    jsr sub_C067

b12_sub_8186:
    ldy #$00
    sty $A6
    sty $5B
    sty $5C
    sty $56
    sty $2B
    sty $0102
    sta MMC3_IRQ_DISABLE,y
    jsr sub_C248
    jsr sub_C25C
    rts

b12_sub_819F:
    lda #$00
    sta pad1_held
    sta pad1_pressed
    jsr sub_CA02
    jsr b12_sub_9184
    jsr b12_sub_8239
    jsr sub_E3FC
    jsr sub_E5F1
    jsr b12_sub_81C9
    lda $0400
    cmp #$0F
    beq b12_sub_819F
    jsr sub_C178
    lda $B4
    beq b12_loc_81C8
    jsr sub_EA5E
b12_loc_81C8:
    rts

b12_sub_81C9:
    jsr sub_C085
    jsr sub_C0A6
    jsr sub_C067
    rts
; Stage order: one byte per step of the game ($AB indexes it). Low 7 bits = area
; ($AA; planet = area>>2, stage = area&3; $14/$15 = transition areas), bit 7 = first stage of a planet.
; $FF ends the list.
stage_order_table:
    .byte $80
b12_dat_81D4:
    .byte $01,$14,$02,$15,$03,$8C,$14,$0D,$15,$0E,$15,$0F,$88,$15,$09,$15
    .byte $08,$14,$0A,$0B,$84,$14,$05,$15,$06,$07,$90,$14,$11,$15,$13,$FF
b12_dat_81F4:
    .byte $05,$04,$2D,$0A,$2D,$0D,$04,$2D,$06,$2D,$01,$2D,$09,$02,$2D,$01
    .byte $2D,$0C,$2D,$06,$2E,$03,$2D,$07,$2D,$09,$0B,$00,$2D,$08,$2B,$2E
b12_dat_8214:
    .byte $12,$09,$09,$15,$09,$12,$12,$09,$15,$09,$09,$09,$12,$15,$09,$12
    .byte $09,$09,$09,$15,$12,$09,$09,$20,$09,$20,$20,$12,$09,$12,$09,$20
    .byte $00,$15,$0D,$06,$1B

b12_sub_8239:
    lda $0440
    and #$DF
    sta $0440
    lda $2B
    and #$01
    beq b12_loc_8248
    rts
b12_loc_8248:
    lda $60
    beq b12_loc_8264
    pha
    lda $0420
    and #$DF
    sta $0420
    dec $60
    pla
    and #$02
    beq b12_loc_8264
    lda $0420
    ora #$20
    sta $0420
b12_loc_8264:
    lda $0400
    cmp #$0E
    beq b12_loc_82A2
    sec
    lda $04C0
    sbc $18
    sta $00
    lda $04E0
    sbc $19
    bne b12_loc_8295
    lda $00
    cmp #$0C
    bcc b12_loc_8295
    cmp #$F8
    bcs b12_loc_8295
    sec
    lda $0520
    sbc $1A
    sta $01
    lda $0540
    sbc $1B
    bmi b12_loc_82A2
    beq b12_loc_82A2
b12_loc_8295:
    jsr sub_D4F5
    lda $0440
    bmi b12_loc_82A1
    lda #$FF
    sta $2B
b12_loc_82A1:
    rts
b12_loc_82A2:
    ldx $0400
    lda b12_tbl_9144,x
    sta $08
    lda b12_tbl_9164,x
    sta $09
    jmp ($08)
b12_loc_82B2:
    jsr b12_sub_8987
    jsr b12_sub_89BC
    jsr b12_sub_89EC
    jsr b12_sub_8BA5
    lda $0400
    cmp #$0A
    beq b12_loc_8310
    jsr b12_sub_8929
    bcc b12_loc_82CB
    rts
b12_loc_82CB:
    jsr b12_sub_88C7
    bcc b12_loc_82D1
    rts
b12_loc_82D1:
    lda pad1_held
    and #$C0
    beq b12_loc_82DD
    lda #$02
    jsr sub_DAB6
    rts
b12_loc_82DD:
    jsr b12_sub_887F
    rts
b12_loc_82E1:
    lda $0460
    cmp #$03
    bne b12_loc_82ED
    lda #$01
    jsr sub_DAB6
b12_loc_82ED:
    jsr b12_sub_8987
    jsr b12_sub_89BC
    jsr b12_sub_89EC
    jsr b12_sub_8BA5
    lda $0400
    cmp #$0A
    beq b12_loc_830A
    jsr b12_sub_8929
    bcs b12_loc_830A
    jsr b12_sub_88C7
    bcc b12_loc_830B
b12_loc_830A:
    rts
b12_loc_830B:
    jsr b12_sub_887F
    bcs b12_loc_830A
b12_loc_8310:
    lda pad1_held
    and #$C0
    bne b12_loc_831B
    lda #$00
    jsr sub_DAB6
b12_loc_831B:
    rts
b12_loc_831C:
    lda #$00
    beq b12_loc_8322
b12_loc_8320:
    lda #$10
b12_loc_8322:
    pha
    jsr b12_sub_8987
    jsr b12_sub_89BC
    jsr b12_sub_89EC
    jsr b12_sub_8BA5
    jsr b12_sub_8929
    bcc b12_loc_8336
    pla
    rts
b12_loc_8336:
    pla
    sta $00
b12_loc_8339:
    lda pad1_pressed
    and #$03
    beq b12_loc_835A
    jsr b12_sub_88C7
    bcc b12_loc_8345
    rts
b12_loc_8345:
    lda $0460
    cmp #$04
    bcc b12_loc_8350
    cmp #$06
    bcc b12_loc_835A
b12_loc_8350:
    lda #$04
    sta $0460
    lda #$00
    sta $0480
b12_loc_835A:
    lda $0400
    cmp #$0C
    beq b12_loc_837D
    ldx #$00
    lda $0460
    cmp #$0E
    beq b12_loc_8378
    lda pad1_held
    and #$F0
    cmp $00
    beq b12_loc_837C
    and #$C0
    beq b12_loc_8378
    ldx #$02
b12_loc_8378:
    txa
    jsr sub_DAB6
b12_loc_837C:
    rts
b12_loc_837D:
    lda #$00
    jsr b12_sub_8495
    ldx #$0A
    lda $0460
    cmp #$0E
    beq b12_loc_8378
    lda pad1_held
    and #$30
    bne b12_loc_8378
    rts
b12_loc_8392:
    jsr b12_sub_8987
    jsr b12_sub_89BC
    jsr b12_sub_89EC
    jsr b12_sub_8BA5
    jsr b12_sub_8929
    bcs b12_loc_83A8
    jsr b12_sub_88C7
    bcc b12_loc_83A9
b12_loc_83A8:
    rts
b12_loc_83A9:
    lda pad1_pressed
    and #$02
    beq b12_loc_83B5
    lda $1F
    ora #$80
    sta $1F
b12_loc_83B5:
    lda $1F
    and #$7E
    sta $00
    lda pad1_held
    lsr a
    lsr a
    lsr a
    lsr a
    beq b12_loc_840A
    cmp #$01
    beq b12_loc_8410
    tax
    lda b12_dat_88B7,x
    cmp $00
    beq b12_loc_83D6
    lda $1F
    bpl b12_loc_8404
    jsr b12_sub_889F
b12_loc_83D6:
    ldx $0400
    lda $0460
    cmp b12_dat_8412,x
    beq b12_sub_83E2
    rts

b12_sub_83E2:
    lda $1F
    bpl b12_loc_8404
    and #$7F
    sta $1F
    tax
    lda $20
    cmp b12_dat_8420,x
    bne b12_loc_83F6
    lda #$00
    sta $20
b12_loc_83F6:
    inc $20
    clc
    adc b12_dat_841C,x
    tax
    lda b12_dat_841C,x
    jsr sub_DAB6
    rts
b12_loc_8404:
    lda #$00
    jsr sub_DAB6
    rts
b12_loc_840A:
    lda #$03
    jsr sub_DAB6
    rts
b12_loc_8410:
    lda #$09
b12_dat_8412:
    jsr sub_DAB6
    rts
    .byte $06,$06,$04,$04,$06,$03
b12_dat_841C:
    .byte $08,$0E,$14,$18
b12_dat_8420:
    .byte $06,$06,$04,$04,$04,$05,$04,$05,$06,$08,$05,$04,$05,$04,$06,$08
    .byte $06,$07,$05,$04,$07,$06,$05,$04
b12_loc_8438:
    lda pad1_held
    and #$01
    beq b12_loc_8479
    lda pad1_held
    and #$F0
    beq b12_loc_8479
    and #$10
    bne b12_loc_8479
    lda pad1_held
    and #$C0
    beq b12_loc_8455
    eor $0420
    and #$40
    beq b12_loc_8479
b12_loc_8455:
    jsr b12_sub_890C
    lda #$01
    sta $0460
    lda pad1_held
    and #$20
    bne b12_loc_8478
    inc $0460
    inc $0460
    lda #$0F
    sta $0480
    lda #$03
    sta $05C0
    lda #$B1
    sta $05A0
b12_loc_8478:
    rts
b12_loc_8479:
    lda pad1_held
    and #$30
    bne b12_loc_849D
    lda pad1_pressed
    and #$02
    beq b12_loc_848B
    lda #$0C
    jsr sub_DAB6
    rts
b12_loc_848B:
    lda #$08
    sta $0480
    lda #$00
    sta $0460

b12_sub_8495:
    sta $05C0
    sta $05A0
    beq b12_loc_84E8
b12_loc_849D:
    and #$10
    beq b12_loc_84DE
    lda $0540
    bmi b12_loc_84B3
    sec
    lda $0520
    sbc $1A
    lda $0540
    sbc $1B
    bcs b12_loc_84C4
b12_loc_84B3:
    lda $1A
    sta $0520
    lda $1B
    sta $0540
    lda #$00
    sta $05C0
    beq b12_loc_84CB
b12_loc_84C4:
    lda #$01
    sta $05C0
    lda #$33
b12_loc_84CB:
    sta $05A0
    jsr b12_sub_8531
    ldy $35
    lda dat_D9FC,y
    bmi b12_loc_84FB
    lda #$16
    jsr sub_DAB6
    rts
b12_loc_84DE:
    lda #$FE
    sta $05C0
    lda #$CD
    sta $05A0
b12_loc_84E8:
    jsr b12_sub_8531
    ldy $35
    lda dat_D9FC,y
    bmi b12_loc_84FB
    lda #$10
    jsr sub_DAB6
    inc $0460
    rts
b12_loc_84FB:
    lda $35
    cmp #$0F
    beq b12_loc_8505
    cmp #$04
    bne b12_loc_8530
b12_loc_8505:
    lda pad1_held
    and #$C0
    beq b12_loc_851A
    eor $0420
    and #$40
    bne b12_loc_851A
    inc $59
    lda $59
    cmp #$14
    bcs b12_loc_8527
b12_loc_851A:
    lda pad1_pressed
    and #$C0
    beq b12_loc_8530
    eor $0420
    and #$40
    bne b12_loc_8530
b12_loc_8527:
    lda #$00
    sta $59
    lda #$18
    jsr sub_DAB6
b12_loc_8530:
    rts

b12_sub_8531:
    lda $0420
    and #$02
    beq b12_loc_8549
    sec
    lda $05A0
    sbc #$80
    sta $05A0
    lda $05C0
    sbc #$00
    sta $05C0
b12_loc_8549:
    jsr b12_sub_8BA5
    lda $0420
    and #$40
    beq b12_loc_8565
    sec
    lda $04C0
    sbc #$08
    sta $08
    lda $04E0
    sbc #$00
    sta $09
    jmp b12_loc_8574
b12_loc_8565:
    clc
    lda $04C0
    adc #$08
    sta $08
    lda $04E0
    adc #$00
    sta $09
b12_loc_8574:
    jsr sub_DAC7
    lda $0420
    and #$FD
    ldy $35
    cpy #$04
    bne b12_loc_8584
    ora #$02
b12_loc_8584:
    sta $0420
    sec
    lda $04C0
    sbc $18
    cmp #$14
    bcc b12_loc_8595
    cmp #$F0
    bcc b12_loc_859B
b12_loc_8595:
    lda #$00
    sta $34
    sta $35
b12_loc_859B:
    rts
b12_loc_859C:
    lda pad1_pressed
    and #$01
    beq b12_loc_85C6
b12_loc_85A2:
    jsr b12_sub_890C
    lda #$01
    sta $0460
    lda pad1_held
    and #$D0
    beq b12_loc_85C5
    inc $0460
    inc $0460
    lda #$0F
    sta $0480
    lda #$03
    sta $05C0
    lda #$B1
    sta $05A0
b12_loc_85C5:
    rts
b12_loc_85C6:
    lda pad1_pressed
    and #$10
    bne b12_loc_85D7
    lda $0460
    beq b12_loc_85DD
    lda pad1_held
    and #$10
    beq b12_loc_85DD
b12_loc_85D7:
    lda #$17
    jsr sub_DAB6
    rts
b12_loc_85DD:
    ldx $0540
    stx $30
    ldy $0520
    sty $2F
    jsr b12_sub_8C55
    sec
    lda $04C0
    sbc $18
    cmp #$10
    bcc b12_loc_85F8
    cmp #$F0
    bcc b12_loc_85FB
b12_loc_85F8:
    jmp b12_loc_85A2
b12_loc_85FB:
    rts
b12_loc_85FC:
    jsr b12_sub_8987
    jsr b12_sub_89BC
    jsr b12_sub_89EC
    jsr b12_sub_8BA5
    lda $0460
    cmp #$02
    bne b12_loc_8612
    jsr b12_sub_8929
b12_loc_8612:
    rts
b12_loc_8613:
    ldx $0460
    cpx #$02
    bcs b12_loc_863B
    inc $0480
    lda $0480
    cmp b12_dat_86C2,x
    bcc b12_loc_862D
    lda #$00
    sta $0480
    inc $0460
b12_loc_862D:
    lda #$4C
    sta $0A
    lda #$00
    sta $0B
    ldx #$00
    jsr sub_E0C4
    rts
b12_loc_863B:
    lda $0460
    cmp #$0E
    bne b12_loc_864C
    lda #$FF
    sta $2B
    lda #$00
    sta $0420
    rts
b12_loc_864C:
    inc $0480
    lda $0480
    cmp #$05
    bcc b12_loc_8673
    lda #$00
    sta $0480
    inc $0460
    lda $0460
    cmp #$0A
    beq b12_loc_8674
    bcc b12_loc_8673
    inc $046C
    inc $046D
    inc $046E
    inc $046F
b12_loc_8673:
    rts
b12_loc_8674:
    ldx #$0C
b12_loc_8676:
    lda $04C0
    sta $04C0,x
    lda $04E0
    sta $04E0,x
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda #$2D
    sta $0400,x
    lda #$00
    sta $0560,x
    sta $05A0,x
    jsr sub_EDEB
    lda $0420
    eor $86B8,x
    sta $0420,x
    lda b12_dat_86C4,x
    sta $0440,x
    lda b12_dat_86BC,x
    sta $0580,x
    lda b12_dat_86BC+4,x
    sta $05C0,x
    jsr sub_DEBA
b12_dat_86BC:
    inx
    cpx #$10
    bne b12_loc_8676
    rts
b12_dat_86C2:
    .byte $28,$3C
b12_dat_86C4:
    .byte $00,$40,$40,$40,$06,$06,$06,$12,$00,$F4,$0C,$00,$80,$80,$C0,$C0
b12_loc_86D4:
    lda $0420
    bmi b12_loc_86DF
    lda #$00
    sta $0460
    rts
b12_loc_86DF:
    lda $0460
    cmp #$07
    bne b12_loc_86EE
    lda #$00
    sta $0480
    jsr b12_sub_8BA5
b12_loc_86EE:
    rts
b12_loc_86EF:
    lda $0460
    beq b12_loc_86FE
    cmp #$03
    bcc b12_loc_86F9
    rts
b12_loc_86F9:
    lda #$00
    sta $0480
b12_loc_86FE:
    lda pad1_pressed
    and #$02
    beq b12_loc_8715
    lda #$11
    sta $00
    lda pad1_held
    and #$20
    beq b12_loc_8710
    inc $00
b12_loc_8710:
    lda $00
    jsr sub_DAB6
b12_loc_8715:
    lda #$01
    sta $0580
    lda #$66
    sta $0560
    lda pad1_held
    and #$C0
    bne b12_loc_8732
    lda $0420
    ldx #$00
    stx $0580
    stx $0560
    beq b12_loc_875E
b12_loc_8732:
    lda $0400
    cmp #$10
    bne b12_loc_8758
    lda $1D
    bne b12_loc_8755
    lda $05C0
    bmi b12_loc_8755
    lda pad1_held
    and #$40
    eor $0420
    and #$40
    beq b12_loc_8755
    lda #$13
    jsr sub_DAB6
    jmp b12_loc_8758
b12_loc_8755:
    jsr b12_sub_8987
b12_loc_8758:
    lda pad1_held
    and #$C0
    sta $1D
b12_loc_875E:
    and #$40
    pha
    ldx $04E0
    stx $30
    ldy $04C0
    sty $2F
    lda $04A0
    sta $04A0
    lda #$00
    sta $00
    lda $0420
    sta $21
    lda #$80
    sta $0420
    pla
    beq b12_loc_8787
    lda #$C0
    sta $0420
b12_loc_8787:
    jsr b12_sub_8A57
    jmp b12_sub_8BA5
b12_loc_878D:
    lda $0460
    cmp #$05
    bne b12_loc_8799
    lda #$00
    sta $0480
b12_loc_8799:
    jmp b12_loc_8715
b12_loc_879C:
    lda $0460
    cmp #$08
    bne b12_loc_87A6
    dec $0400
b12_loc_87A6:
    lda pad1_pressed
    and #$02
    beq b12_loc_87CB
    lda $0400
    cmp #$14
    beq b12_loc_87CB
    lda $0460
    cmp #$04
    bcs b12_loc_87CB
    cmp #$02
    bcc b12_loc_87C3
    lda #$01
    sta $0460
b12_loc_87C3:
    lda #$00
    sta $0480
    inc $0400
b12_loc_87CB:
    jmp b12_loc_8715
b12_loc_87CE:
    lda $0460
    cmp #$04
    bcc b12_loc_87E3
    lda #$10
    jsr sub_DAB6
    jsr b12_sub_8904
    lda #$01
    sta $0460
    rts
b12_loc_87E3:
    jsr b12_sub_89EC
    jsr b12_sub_8BA5
    rts
b12_loc_87EA:
    lda $0460
    cmp #$02
    bcs b12_loc_87FF
    lda #$00
    sta $05A0
    lda #$02
    sta $05C0
    jsr b12_sub_8BA5
    rts
b12_loc_87FF:
    cmp #$04
    beq b12_loc_8811
    lda #$00
    sta $0560
    lda #$01
    sta $0580
    jsr b12_sub_89EC
    rts
b12_loc_8811:
    lda #$FF
    sta $05C0
    lda #$00
    sta $05A0
    jsr sub_DAB6
    rts
b12_loc_881F:
    lda $0460
    cmp #$03
    beq b12_loc_8811
    lda #$01
    sta $05C0
    lda #$60
    sta $05A0
    jsr b12_sub_8BA5
    rts
b12_loc_8834:
    lda $0460
    pha
    cmp #$02
    bne b12_loc_8849
    lda $0480
    bne b12_loc_8849
    lda $0440
    eor #$40
    sta $0440
b12_loc_8849:
    pla
    cmp #$04
    bne b12_loc_885C
    lda $0420
    eor #$40
    sta $0420
    lda #$0A
    jsr sub_DAB6
    rts
b12_loc_885C:
    lda #$02
    sta $0580
    lda #$00
    sta $0560
    jsr b12_sub_89EC
    rts
b12_loc_886A:
    lda $0460
    cmp #$07
    bne b12_loc_887D
    lsr $0420
    lda $0429
    bmi b12_loc_887D
    lda #$FE
    sta $2B
b12_loc_887D:
    rts
    .byte $60

b12_sub_887F:
    lda pad1_pressed
    and #$02
    bne b12_loc_8887
    clc
    rts
b12_loc_8887:
    lda pad1_held
    lsr a
    lsr a
    lsr a
    lsr a
    beq b12_loc_8897
    cmp #$01
    bne b12_loc_889E
    lda #$09
    bne b12_loc_8899
b12_loc_8897:
    lda #$03
b12_loc_8899:
    jsr sub_DAB6
    sec
    rts
b12_loc_889E:
    tax

b12_sub_889F:
    lda frame_counter
    and #$01
    clc
    adc b12_dat_88B7,x
    ora #$80
    sta $1F
    lda #$00
    sta $20
    jsr b12_sub_83E2
    jsr b12_sub_8987
    sec
    rts
b12_dat_88B7:
    .byte $00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

b12_sub_88C7:
    lda pad1_pressed
    and #$01
    bne b12_loc_88DB
    lda pad1_held
    and #$01
    beq b12_loc_88D9
    lda pad1_held
    and #$20
    bne b12_loc_88E1
b12_loc_88D9:
    clc
    rts
b12_loc_88DB:
    lda pad1_held
    and #$20
    beq b12_loc_88F7
b12_loc_88E1:
    lda $0420
    and #$01
    bne b12_loc_890A
    lda #$15
    jsr sub_DAB6
    lda #$FF
    sta $05C0
    sta $05A0
    bne b12_sub_8904
b12_loc_88F7:
    jsr b12_sub_890C
    lda #$04
    sta $05C0
    lda #$44
    sta $05A0

b12_sub_8904:
    lda pad1_held
    and #$C0
    sta $1D
b12_loc_890A:
    sec
    rts

b12_sub_890C:
    lda $0520
    sta $59
    lda $0540
    sta $5A
    lda #$12
    jsr queue_sound
    lda #$10
    jsr sub_DAB6
    lda #$FF
    sta $05A0
    sta $05C0
    rts

b12_sub_8929:
    lda $34
    cmp #$05
    beq b12_loc_8935
    lda $35
    cmp #$05
    bne b12_loc_8947
b12_loc_8935:
    lda area
    cmp #$0A
    beq b12_loc_8947
    cmp #$0B
    beq b12_loc_8947
    lda $60
    bne b12_loc_8947
    jsr sub_D68A
    rts
b12_loc_8947:
    lda $34
    ora $35
    beq b12_loc_8969
    lda $0420
    and #$FE
    sta $0420
    ldx $34
    lda b12_dat_8977,x
    ldx $35
    ora b12_dat_8977,x
    and #$01
    ora $0420
    sta $0420
    clc
    rts
b12_loc_8969:
    lda #$10
    jsr sub_DAB6
    lda #$01
    sta $0460
    sec
    jmp b12_sub_8904
b12_dat_8977:
    .byte $00,$00,$03,$00,$01,$03,$00,$03,$03,$03,$03,$03,$03,$03,$01,$03

b12_sub_8987:
    lda pad1_held
    and #$C0
    beq b12_loc_89BB
    lda $0420
    and #$BF
    sta $0420
    lda $0440
    and #$BF
    sta $0440
    lda $21
    and #$BF
    sta $21
    lda pad1_held
    and #$40
    pha
    ora $0420
    sta $0420
    pla
    pha
    ora $0440
    sta $0440
    pla
    ora $21
    sta $21
b12_loc_89BB:
    rts

b12_sub_89BC:
    ldx $0400
    lda b12_dat_89CC,x
    sta $0560
    lda b12_dat_89DC,x
    sta $0580
    rts
b12_dat_89CC:
    .byte $00,$66,$1C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$AA,$00
b12_dat_89DC:
    .byte $00,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$00

b12_sub_89EC:
    lda $0420
    sta $21
    ldx $04E0
    stx $30
    ldy $04C0
    sty $2F
    lda $04A0
    sta $04A0
    lda #$00
    sta $00
    lda $62
    ora $63
    beq b12_sub_8A57
    lda $61
    eor $0420
    and #$40
    beq b12_loc_8A46
    sec
    lda $0560
    sbc $62
    sta $0560
    lda $0580
    sbc $63
    sta $0580
    bcs b12_sub_8A57
    lda $0560
    eor #$FF
    adc #$01
    sta $0560
    lda $0580
    eor #$FF
    adc #$00
    sta $0580
    lda $0420
    eor #$40
    sta $0420
    jmp b12_sub_8A57
b12_loc_8A46:
    clc
    lda $0560
    adc $62
    sta $0560
    lda $0580
    adc $63
    sta $0580

b12_sub_8A57:
    sec
    lda $04C0
    sbc $18
    sta $00
    lda $6D
    beq b12_loc_8A9A
    and #$40
    bne b12_loc_8A6F
    lda $00
    cmp #$14
    bcs b12_loc_8A9A
    bcc b12_loc_8A75
b12_loc_8A6F:
    lda $00
    cmp #$F0
    bcc b12_loc_8A9A
b12_loc_8A75:
    lda $6D
    eor $0420
    and #$40
    bne b12_loc_8A8B
    sec
    lda $0560
    sbc $6B
    lda $0580
    sbc $6C
    bcs b12_loc_8A9A
b12_loc_8A8B:
    lda $6D
    sta $0420
    lda $6B
    sta $0560
    lda $6C
    sta $0580
b12_loc_8A9A:
    lda $0420
    and #$40
    beq b12_loc_8AF7
    txa
    bne b12_loc_8AA8
    cpy #$14
    bcc b12_loc_8AB9
b12_loc_8AA8:
    lda $56
    and #$01
    beq b12_loc_8AB4
    lda $00
    cmp #$14
    bcc b12_loc_8AB9
b12_loc_8AB4:
    ldx #$00
    jsr sub_DFF5
b12_loc_8AB9:
    sec
    lda $04C0
    sbc #$07
    sta $08
    lda $04E0
    sbc #$00
    sta $09
    jsr sub_D96C
    jsr b12_sub_910E
    lda $00
    beq b12_loc_8AE7
    lda $08
    and #$07
    eor #$07
    sec
    adc $04C0
    sta $04C0
    lda $04E0
    adc #$00
    sta $04E0
b12_loc_8AE7:
    sec
    lda $2F
    sbc $04C0
    bpl b12_loc_8B53
    clc
    eor #$FF
    adc #$01
    jmp b12_loc_8B7C
b12_loc_8AF7:
    lda $1C
    and #$01
    bne b12_loc_8B01
    cpx $42
    bne b12_loc_8B05
b12_loc_8B01:
    cpy #$F0
    bcs b12_loc_8B16
b12_loc_8B05:
    lda $56
    and #$01
    beq b12_loc_8B11
    lda $00
    cmp #$F0
    bcs b12_loc_8B16
b12_loc_8B11:
    ldx #$00
    jsr sub_E013
b12_loc_8B16:
    clc
    lda $04C0
    adc #$07
    sta $08
    lda $04E0
    adc #$00
    sta $09
    jsr sub_D96C
    jsr b12_sub_910E
    lda $00
    beq b12_loc_8B46
    lda $08
    and #$07
    sta $00
    sec
    lda $04C0
    sbc $00
    sta $04C0
    lda $04E0
    sbc #$00
    sta $04E0
b12_loc_8B46:
    sec
    lda $04C0
    sbc $2F
    bpl b12_loc_8B7C
    clc
    eor #$FF
    adc #$01
b12_loc_8B53:
    sta $00
    beq b12_loc_8B72
    lda $1C
    and #$01
    bne b12_loc_8B76
    lda $56
    and #$01
    bne b12_loc_8B72
    sec
    lda $04C0
    sbc $18
    cmp #$80
    bcs b12_loc_8B72
    lda $00
    jsr sub_C0E5
b12_loc_8B72:
    lda #$01
    sta $5F
b12_loc_8B76:
    lda $21
    sta $0420
    rts
b12_loc_8B7C:
    sta $00
    beq b12_loc_8B9B
    lda $1C
    and #$01
    bne b12_loc_8B9F
    lda $56
    and #$01
    bne b12_loc_8B9B
    sec
    lda $04C0
    sbc $18
    cmp #$80
    bcc b12_loc_8B9B
    lda $00
    jsr sub_C0EE
b12_loc_8B9B:
    lda #$00
    sta $5F
b12_loc_8B9F:
    lda $21
    sta $0420
    rts

b12_sub_8BA5:
    lda #$00
    sta $62
    sta $63
    sta $64
    ldx $0540
    stx $30
    ldy $0520
    sty $2F
    lda #$00
    sta $00
    sta $01
    lda $05C0
    bpl b12_loc_8BC4
    dec $01
b12_loc_8BC4:
    lda $05A0
    pha
    lda $05C0
    pha
    bmi b12_loc_8BDC
    cmp #$04
    bcc b12_loc_8BDC
    lda #$04
    sta $05C0
    lda #$00
    sta $05A0
b12_loc_8BDC:
    sec
    lda $0500
    sbc $05A0
    sta $0500
    lda $0520
    sbc $05C0
    sta $0520
    lda $0540
    sbc $01
    sta $0540
    pla
    sta $05C0
    pla
    sta $05A0
    ldx #$00
    lda $05C0
    bmi b12_sub_8C55
    jsr b12_sub_8D7D
    jsr sub_D871
    jsr b12_sub_90EB
    lda $00
    beq b12_loc_8C34
    lda #$00
    sta $05C0
    sta $05A0
    lda $0A
    and #$07
    eor #$07
    sec
    adc $0520
    sta $0520
    cmp #$F0
    bcc b12_loc_8C34
    adc #$10
    sta $0520
    inc $0540
b12_loc_8C34:
    sec
    lda $2F
    sbc $0520
    php
    bpl b12_loc_8C42
    clc
    eor #$FF
    adc #$01
b12_loc_8C42:
    ldy $30
    cpy $0540
    beq b12_loc_8C4C
    sec
    sbc #$10
b12_loc_8C4C:
    plp
    bpl b12_loc_8C52
    jmp b12_loc_8D31
b12_loc_8C52:
    jmp b12_loc_8CEA

b12_sub_8C55:
    lda $0520
    cmp #$F0
    bcc b12_loc_8C69
    adc #$0F
    sta $0520
    lda $0540
    adc #$00
    sta $0540
b12_loc_8C69:
    ldx #$00
    lda #$10
    jsr b12_sub_8DAC
    jsr sub_D871
    jsr b12_sub_8DDB
    bcs b12_loc_8CCF
    jsr b12_sub_8E73
    bcs b12_loc_8CCF
    lda $00
    bne b12_loc_8C8A
    jsr b12_sub_8E45
    bcs b12_loc_8CCF
    lda $00
    beq b12_loc_8CAD
b12_loc_8C8A:
    jsr b12_sub_8DCD
    lda $0400
    cmp #$0A
    bcc b12_loc_8CA3
    cmp #$0E
    beq b12_loc_8CA3
    lda pad1_held
    and #$C0
    beq b12_loc_8CA0
    lda #$01
b12_loc_8CA0:
    jsr sub_DAB6
b12_loc_8CA3:
    lda #$00
    sta $05A0
    sta $05C0
    beq b12_loc_8CCF
b12_loc_8CAD:
    lda pad1_held
    and #$10
    beq b12_loc_8CCF
    lda area
    cmp #$0A
    beq b12_loc_8CCF
    jsr b12_sub_8D7D
    jsr sub_DB1D
    lda $00
    beq b12_loc_8CCF
    cmp #$0E
    beq b12_loc_8CCF
    jsr b12_sub_8DCD
    lda #$0B
    jsr sub_DAB6
b12_loc_8CCF:
    sec
    lda $0520
    sbc $2F
    php
    bpl b12_loc_8CDD
    clc
    eor #$FF
    adc #$01
b12_loc_8CDD:
    ldy $0540
    cpy $30
    beq b12_loc_8CE7
    sec
    sbc #$10
b12_loc_8CE7:
    plp
    bpl b12_loc_8D31
b12_loc_8CEA:
    sta $00
    lda $1C
    cmp #$02
    beq b12_loc_8D2E
    lda $0540
    bmi b12_loc_8D24
    lda #$00
    sta $01
    lda $0540
    cmp $1B
    beq b12_loc_8D06
    lda #$10
    sta $01
b12_loc_8D06:
    lda $1C
    cmp #$02
    beq b12_loc_8D24
    lda $56
    and #$02
    bne b12_loc_8D24
    sec
    lda $0520
    sbc $1A
    sec
    sbc $01
    cmp #$60
    bcs b12_loc_8D24
    lda $00
    jsr sub_C0F7
b12_loc_8D24:
    lda $1C
    and #$01
    beq b12_loc_8D2E
    lda #$01
    sta $5F
b12_loc_8D2E:
    jmp b12_loc_8D5D
b12_loc_8D31:
    sta $00
    lda $1C
    cmp #$02
    beq b12_loc_8D5D
    lda $56
    and #$02
    bne b12_loc_8D53
    lda $0540
    bmi b12_loc_8D53
    sec
    lda $0520
    sbc $1A
    cmp #$60
    bcc b12_loc_8D53
    lda $00
    jsr sub_C100
b12_loc_8D53:
    lda $1C
    and #$01
    beq b12_loc_8D5D
    lda #$00
    sta $5F
b12_loc_8D5D:
    sec
    lda $05A0
    sbc $32
    sta $05A0
    lda $05C0
    sbc $33
    sta $05C0
    cmp #$FB
    bne b12_loc_8D7C
    lda #$FC
    sta $05C0
    lda #$00
    sta $05A0
b12_loc_8D7C:
    rts

b12_sub_8D7D:
    lda $0520
    cmp #$F0
    bcc b12_loc_8D89
    sbc #$10
    sta $0520
b12_loc_8D89:
    ldx #$00
    lda #$10

b12_sub_8D8D:
    sta $0A
    sec
    lda $0520,x
    sbc $0A
    bcs b12_loc_8D9A
    sbc #$0F
    clc
b12_loc_8D9A:
    sta $0A
    lda $0540,x
    sbc #$00
    sta $0B
    bpl b12_loc_8DAB
    lda #$00
    sta $0A
    sta $0B
b12_loc_8DAB:
    rts

b12_sub_8DAC:
    sta $0A
    clc
    lda $0520,x
    adc $0A
    cmp #$F0
    bcc b12_loc_8DBB
    adc #$0F
    sec
b12_loc_8DBB:
    sta $0A
    lda $0540,x
    adc #$00
    sta $0B
    bpl b12_loc_8DCC
    lda #$00
    sta $0A
    sta $0B
b12_loc_8DCC:
    rts

b12_sub_8DCD:
    lda $0520
    and #$F8
    sta $0520
    lda #$00
    sta $0500
    rts

b12_sub_8DDB:
    lda $5D
    beq b12_loc_8E34
    ldx #$0F
b12_loc_8DE1:
    ldy $0166,x
    beq b12_loc_8E31
    lda $0176,x
    cmp b12_dat_8E3A,y
    bcc b12_loc_8E31
    sec
    lda $0530,x
    sbc $0520
    bcs b12_loc_8DFA
    sec
    sbc #$10
b12_loc_8DFA:
    cmp b12_dat_8E35,y
    beq b12_loc_8E01
    bcs b12_loc_8E31
b12_loc_8E01:
    sec
    lda $0530,x
    sbc b12_dat_8E35,y
    bcs b12_loc_8E0D
    sbc #$0F
    clc
b12_loc_8E0D:
    sta $01
    sta $0520
    lda $0550,x
    sbc #$00
    sta $0540
    lda $0570,x
    sta $62
    lda $0590,x
    sta $63
    lda $0430,x
    sta $61
    txa
    ora #$10
    sta $64
    jmp b12_loc_8EF7
b12_loc_8E31:
    dex
    bpl b12_loc_8DE1
b12_loc_8E34:
    clc
b12_dat_8E35:
    rts
    .byte $20,$1A,$1F,$22
b12_dat_8E3A:
    .byte $1E,$1C,$16,$1B,$1E
b12_dat_8E3F:
    .byte $1A,$22,$2C,$21,$24,$20

b12_sub_8E45:
    lda $5E
    beq b12_loc_8E71
    ldx #$0F
b12_loc_8E4B:
    ldy $0166,x
    beq b12_loc_8E6E
    lda $0176,x
    cmp b12_dat_8E35,y
    bcc b12_loc_8E6E
    sec
    lda $0530,x
    sbc $0520
    bcs b12_loc_8E64
    sec
    sbc #$10
b12_loc_8E64:
    cmp b12_dat_8E3F,y
    beq b12_loc_8E6B
    bcs b12_loc_8E6E
b12_loc_8E6B:
    jmp b12_loc_8E01
b12_loc_8E6E:
    dex
    bpl b12_loc_8E4B
b12_loc_8E71:
    clc
    rts

b12_sub_8E73:
    ldx area
    lda b12_dat_8EA4,x
    bne b12_loc_8E96
    lda $34
    cmp #$0E
    bne b12_loc_8E84
    lda #$00
    sta $34
b12_loc_8E84:
    lda $35
    cmp #$0E
    bne b12_loc_8E8E
    lda #$00
    sta $35
b12_loc_8E8E:
    ora $34
    bne b12_loc_8E94
    sta $00
b12_loc_8E94:
    clc
    rts
b12_loc_8E96:
    tax
    lda b12_dat_8EBB,x
    sta $0C
    lda b12_dat_8EC4,x
    sta $0D
    jmp ($0C)
b12_dat_8EA4:
    .byte $00,$00,$00,$00,$00,$00,$02,$00,$01,$00,$04,$09,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00
b12_dat_8EBB:
    .byte $00,$CE,$2E,$A7,$C0,$73,$6E,$91,$91
b12_dat_8EC4:
    .byte $CE,$8E,$8F,$8F,$8F,$90,$90,$90,$90,$90
b12_loc_8ECE:
    lda $4E
    lsr a
    and #$0F
    sta $01
    lda $4E
    and #$20
    bne b12_loc_8EE4
    clc
    lda $01
    eor #$0F
    adc #$01
    sta $01
b12_loc_8EE4:
    clc
    lda #$81
    adc $01
    sta $01
    lda $0540
    bmi b12_loc_8F2C
    lda $0520
    cmp #$80
    bcc b12_loc_8F2C
b12_loc_8EF7:
    lda $0400
    cmp #$0A
    bcc b12_loc_8F14
    cmp #$0E
    beq b12_loc_8F14
    lda $0520
    cmp $01
    bcc b12_loc_8F2C
    lda pad1_held
    and #$C0
    beq b12_loc_8F11
    lda #$01
b12_loc_8F11:
    jsr sub_DAB6
b12_loc_8F14:
    lda $01
    sta $0520
    lda #$02
    sta $35
    sta $34
    lda #$00
    sta $05A0
    sta $05C0
    sta $0500
    sec
    rts
b12_loc_8F2C:
    clc
    rts
b12_loc_8F2E:
    sec
    lda $0520
    sbc $1A
    sta $01
    lda $0540
    beq b12_loc_8FA5
    cmp $1B
    bcc b12_loc_8FA5
    beq b12_loc_8F48
    sec
    lda $01
    sbc #$10
    sta $01
b12_loc_8F48:
    lda $01
    cmp #$81
    bcc b12_loc_8FA5
    ldy #$00
    sty $00
    cmp #$90
    bcc b12_loc_8F95
    ldy $0400
    cpy #$0A
    bcc b12_loc_8F61
    cmp #$98
    bcc b12_loc_8F95
b12_loc_8F61:
    lda $70
    bne b12_loc_8F95
    clc
    lda $04C0
    adc #$08
    and #$F0
    lsr a
    lsr a
    lsr a
    tay
    lda dat_F533,y
    and $6E
    bne b12_loc_8F7F
    lda dat_F534,y
    and $6F
    beq b12_loc_8F83
b12_loc_8F7F:
    lda #$01
    sta $70
b12_loc_8F83:
    sec
    lda $01
    sbc #$98
    sta $01
    sec
    lda $0520
    sbc $01
    sta $01
    jmp b12_loc_8EF7
b12_loc_8F95:
    lda $01
    cmp #$B0
    bcc b12_loc_8F9F
    lda #$80
    sta $70
b12_loc_8F9F:
    lda #$00
    sta $34
    sta $35
b12_loc_8FA5:
    clc
    rts
b12_loc_8FA7:
    lda $0540
    cmp #$01
    bne b12_loc_8FBD
    lda $0620
    cmp #$81
    bcc b12_loc_8FBD
    lda #$00
    sta $00
    sta $34
    sta $35
b12_loc_8FBD:
    rts
b12_loc_8FBE:
    clc
    rts
b12_loc_8FC0:
    lda #$00
    sta $042B
    lda $34
    ora $35
    beq b12_loc_8FBE
    lda $34
    beq b12_loc_8FE5
    cmp #$0E
    beq b12_loc_8FE5
    cmp #$05
    bne b12_loc_8FBE
    lda $35
    beq b12_loc_8FF5
    cmp #$0E
    beq b12_loc_8FF5
    cmp #$05
    beq b12_loc_8FF5
    bne b12_loc_8FBE
b12_loc_8FE5:
    lda $35
    beq b12_loc_8FF1
    cmp #$05
    beq b12_loc_8FF5
    cmp #$0E
    bne b12_loc_8FBE
b12_loc_8FF1:
    ldx #$80
    bne b12_loc_8FF7
b12_loc_8FF5:
    ldx #$1A
b12_loc_8FF7:
    lda $0400
    cmp #$0A
    bcc b12_loc_900B
    sec
    lda $0520
    sbc $59
    lda $0540
    sbc $5A
    bcc b12_loc_906E
b12_loc_900B:
    stx $05A0
    lda #$FF
    sta $05C0
    lda $0400
    cmp #$0A
    bcc b12_loc_9023
    cmp #$0E
    beq b12_loc_9023
    lda #$00
    jsr sub_DAB6
b12_loc_9023:
    lda $0420
    and #$40
    sta $044B
    lda #$80
    sta $042B
    lda #$AE
    sta $040B
    lda $04C0
    sta $04CB
    lda $04E0
    sta $04EB
    lda $0520
    sta $052B
    lda $0540
    sta $054B
    ldx #$0B
    lda #$0E
    sta $0B
    clc
    jsr sub_E0AA
    lda $046B
    cmp #$03
    bcc b12_loc_9066
    lda #$00
    sta $046B
    sta $048B
b12_loc_9066:
    lda #$02
    sta $35
    sta $34
    sec
    rts
b12_loc_906E:
    lda #$00
    sta $042B
b12_loc_9073:
    ldx #$01
b12_loc_9075:
    lda $34,x
    cmp #$0E
    beq b12_loc_907F
    cmp #$05
    bne b12_loc_9083
b12_loc_907F:
    lda #$00
    sta $34,x
b12_loc_9083:
    dex
    bpl b12_loc_9075
    lda $34
    ora $35
    bne b12_loc_9090
    lda #$00
    sta $00
b12_loc_9090:
    rts
b12_loc_9091:
    lda $0440
    bpl b12_loc_90CD
    lda $0620
    cmp #$30
    bcs b12_loc_90CD
    ldx area
    cpx #$05
    beq b12_loc_90C5
    cmp #$28
    bcs b12_loc_90AC
    lda #$80
    sta $70
    rts
b12_loc_90AC:
    lda $04E0
    bne b12_loc_90BC
    lda $04C0
    and #$E0
    cmp #$80
    beq b12_loc_90CD
    bne b12_loc_90C5
b12_loc_90BC:
    lda $04C0
    and #$E0
    cmp #$40
    beq b12_loc_90CD
b12_loc_90C5:
    lda #$FF
    sta $05A0
    sta $05C0
b12_loc_90CD:
    rts
b12_loc_90CE:
    lda $0540
    bmi b12_loc_90DA
    lda $0520
    cmp #$80
    bcs b12_loc_90E3
b12_loc_90DA:
    lda #$00
    sta $59
    sta $5A
    jmp b12_loc_8FC0
b12_loc_90E3:
    lda #$00
    sta $042B
    jmp b12_loc_8ECE

b12_sub_90EB:
    ldx area
    lda b12_dat_90F6,x
    bne b12_loc_90F3
    rts
b12_loc_90F3:
    jmp b12_loc_911E
b12_dat_90F6:
    .byte $00,$00,$00,$00,$00,$07,$00,$08,$00,$00,$06,$06,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00

b12_sub_910E:
    lda $0560
    ora $0580
    beq b12_loc_9116
b12_loc_9116:
    ldx area
    lda b12_dat_912C,x
    bne b12_loc_911E
    rts
b12_loc_911E:
    tax
    lda b12_dat_8EBB,x
    sta $0C
    lda b12_dat_8EC4,x
    sta $0D
    jmp ($0C)
b12_dat_912C:
    .byte $00,$00,$00,$00,$00,$00,$03,$00,$00,$00,$05,$05,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00
b12_tbl_9144:
    .byte <b12_loc_82B2,<b12_loc_82ED,<b12_loc_82E1,<b12_loc_831C,<b12_loc_8392,<b12_loc_8392,<b12_loc_8392,<b12_loc_8392
    .byte <b12_loc_8392,<b12_loc_8320,<b12_loc_8438,<b12_loc_859C,<b12_loc_8339,<b12_loc_85FC,<b12_loc_8613,<b12_loc_86D4
    .byte <b12_loc_86EF,<b12_loc_878D,<b12_loc_878D,<b12_loc_87A6,<b12_loc_879C,<b12_loc_87CE,<b12_loc_87EA,<b12_loc_881F
    .byte <b12_loc_8834,<b12_loc_886A
    .byte $7E,$7E,$7E,$7E,$7E,$7E
b12_tbl_9164:
    .byte >b12_loc_82B2,>b12_loc_82ED,>b12_loc_82E1,>b12_loc_831C,>b12_loc_8392,>b12_loc_8392,>b12_loc_8392,>b12_loc_8392
    .byte >b12_loc_8392,>b12_loc_8320,>b12_loc_8438,>b12_loc_859C,>b12_loc_8339,>b12_loc_85FC,>b12_loc_8613,>b12_loc_86D4
    .byte >b12_loc_86EF,>b12_loc_878D,>b12_loc_878D,>b12_loc_87A6,>b12_loc_879C,>b12_loc_87CE,>b12_loc_87EA,>b12_loc_881F
    .byte >b12_loc_8834,>b12_loc_886A
    .byte $88,$88,$88,$88,$88,$88

b12_sub_9184:
    lda $1C
    cmp #$01
    beq b12_loc_91BF
    sec
    lda $18
    sbc #$80
    and #$F0
    sta $08
    lda $19
    sbc #$00
    sta $09
    bpl b12_loc_91A1
    lda #$00
    sta $08
    sta $09
b12_loc_91A1:
    ldy #$00
b12_loc_91A3:
    lda $0780,y
    and #$0F
    cmp $09
    bcc b12_loc_91B7
    bne b12_loc_91BC
    lda $0780,y
    and #$F0
    cmp $08
    bcs b12_loc_91BC
b12_loc_91B7:
    iny
    cpy #$20
    bne b12_loc_91A3
b12_loc_91BC:
    sty $4C
    rts
b12_loc_91BF:
    sec
    lda $1A
    sbc #$80
    and #$F0
    sta $08
    lda $1B
    sbc #$00
    sta $09
    bpl b12_loc_91D6
    lda #$00
    sta $08
    sta $09
b12_loc_91D6:
    ldy #$00
b12_loc_91D8:
    lda $07A0,y
    and #$0F
    cmp $09
    bcc b12_loc_91EC
    bne b12_loc_91F1
    lda $07A0,y
    and #$F0
    cmp $08
    bcs b12_loc_91F1
b12_loc_91EC:
    iny
    cpy #$20
    bne b12_loc_91D8
b12_loc_91F1:
    sty $4C
    rts
    .byte $BD,$E0,$05,$10,$10,$A9,$40,$9D,$00,$04,$20,$E3,$E0,$A9,$01,$9D
    .byte $21,$04,$4C,$6F,$E3,$BC,$40,$06,$D0,$45,$BD,$40,$05,$10,$0B,$A9
    .byte $02,$9D,$40,$06,$A9,$32,$9D,$06,$01,$60,$BD,$06,$01,$D0,$19,$9D
    .byte $60,$05,$9D,$C0,$05,$A9,$03,$9D,$80,$05,$A9,$40,$9D,$06,$01,$A5
    .byte $B0,$29,$7F,$69,$7E,$9D,$A0,$05,$20,$E4,$99,$D0,$11,$A9,$48,$9D
    .byte $A0,$05,$A5,$B0,$29,$1F,$69,$01,$9D,$06,$01,$FE,$40,$06,$60,$88
    .byte $D0,$0C,$20,$F1,$DE,$DE,$06,$01,$D0,$F4,$DE,$40,$06,$60,$88,$D0
    .byte $31,$DE,$06,$01,$D0,$2B,$BD,$16,$01,$C9,$06,$90,$05,$A9,$00,$9D
    .byte $16,$01,$A8,$B9,$CD,$92,$9D,$C0,$04,$A9,$00,$9D,$E0,$04,$9D,$20
    .byte $05,$9D,$40,$05,$A9,$80,$9D,$A0,$05,$A9,$FE,$9D,$C0,$05,$FE,$40
    .byte $06,$60,$20,$F7,$DE,$20,$2F,$E0,$BC,$16,$01,$B9,$D3,$92,$DD,$20
    .byte $05,$B0,$EE,$9D,$20,$05,$FE,$16,$01,$A9,$41,$20,$24,$E2,$A9,$00
    .byte $9D,$40,$06,$E8,$8A,$29,$0F,$AA,$A0,$43,$20,$AA,$DE,$A6,$00,$A9
    .byte $08,$85,$0B,$20,$CD,$E0,$4C,$7B,$E2,$C8,$10,$48,$E4,$20,$88,$50
    .byte $60,$78,$80,$A0,$A0,$20,$F7,$DE,$BD,$E0,$05,$10,$03,$4C,$F9,$91
    .byte $A9,$00,$9D,$80,$04,$9D,$A0,$05,$9D,$60,$05,$BD,$20,$04,$29,$08
    .byte $F0,$19,$AD,$40,$05,$D0,$13,$AD,$20,$05,$C9,$C8,$B0,$0C,$A9,$83
    .byte $9D,$20,$04,$DE,$00,$04,$E8,$5E,$20,$04,$60,$BD,$40,$05,$D0,$07
    .byte $BD,$20,$05,$C9,$B8,$B0,$EC,$BD,$36,$01,$A8,$2A,$2A,$2A,$29,$03
    .byte $9D,$60,$04,$98,$29,$0F,$A8,$BD,$C1,$04,$9D,$C0,$04,$BD,$E1,$04
    .byte $9D,$E0,$04,$BD,$21,$05,$9D,$20,$05,$BD,$41,$05,$9D,$40,$05,$B9
    .byte $62,$93,$9D,$C0,$05,$B9,$6D,$93,$A8,$29,$3F,$9D,$80,$05,$98,$29
    .byte $40,$5D,$41,$04,$29,$40,$09,$83,$9D,$20,$04,$4C,$BA,$DE,$FE,$06
    .byte $0E,$16,$16,$12,$1A,$12,$11,$0E,$16,$00,$00,$00,$00,$42,$00,$00
    .byte $4C,$00,$05,$44,$A9,$01,$85,$6A,$BD,$40,$04,$30,$01,$60,$5E,$20
    .byte $04,$A2,$0E,$A0,$41,$4C,$AA,$DE,$20,$F7,$DE,$BD,$E0,$05,$10,$03
    .byte $4C,$14,$95,$BC,$60,$04,$B9,$B2,$93,$9D,$35,$01,$BD,$60,$04,$C9
    .byte $02,$B0,$01,$60,$A9,$00,$9D,$40,$06,$A9,$46,$4C,$24,$E2,$00,$01
    .byte $03,$20,$F7,$DE,$BD,$E0,$05,$10,$03,$4C,$14,$95,$BC,$60,$04,$B9
    .byte $00,$94,$9D,$35,$01,$BD,$60,$04,$C9,$03,$F0,$09,$C9,$05,$D0,$11
    .byte $A9,$46,$4C,$24,$E2,$BD,$80,$04,$D0,$07,$A0,$49,$20,$8E,$DE,$90
    .byte $01,$60,$BD,$20,$04,$A6,$00,$29,$40,$1D,$20,$04,$9D,$20,$04,$A9
    .byte $08,$9D,$C0,$05,$A9,$14,$9D,$80,$05,$4C,$BA,$DE,$03,$04,$04,$05
    .byte $05,$03,$20,$F7,$DE,$BD,$E0,$05,$10,$03,$4C,$14,$95,$BC,$60,$04
    .byte $B9,$34,$94,$9D,$35,$01,$BD,$60,$04,$C9,$05,$F0,$09,$C9,$06,$D0
    .byte $0A,$A9,$46,$4C,$24,$E2,$BD,$80,$04,$F0,$01,$60,$E8,$4C,$3B,$95
    .byte $03,$42,$42,$42,$03,$86,$03,$20,$F7,$DE,$BD,$E0,$05,$10,$03,$4C
    .byte $14,$95,$BC,$60,$04,$B9,$09,$95,$9D,$35,$01,$BC,$60,$04,$C0,$03
    .byte $90,$57,$D0,$56,$BD,$80,$04,$D0,$40,$9D,$60,$05,$9D,$80,$05,$9D
    .byte $A0,$05,$A9,$05,$9D,$C0,$05,$20,$7B,$E2,$A5,$0A,$20,$1A,$E3,$C9
    .byte $20,$B0,$0D,$20,$BD,$E1,$E6,$09,$D0,$06,$A5,$08,$C9,$E0,$90,$0B
    .byte $DE,$C0,$05,$FE,$80,$05,$A9,$5E,$9D,$60,$05,$A9,$10,$85,$0B,$20
    .byte $CD,$E0,$46,$B0,$D0,$13,$4C,$AC,$E2,$A9,$01,$9D,$80,$04,$20,$2F
    .byte $E0,$BD,$C0,$05,$10,$03,$FE,$60,$04,$60,$C0,$04,$D0,$1B,$A9,$00
    .byte $9D,$80,$04,$A9,$10,$85,$30,$A9,$08,$85,$2F,$20,$2A,$DF,$A5,$06
    .byte $F0,$06,$FE,$60,$04,$FE,$40,$06,$60,$C0,$07,$90,$FB,$BD,$40,$06
    .byte $C9,$02,$F0,$0B,$C9,$05,$F0,$07,$C9,$08,$D0,$CD,$4C,$14,$95,$20
    .byte $7B,$E2,$A9,$18,$85,$0C,$85,$0D,$A9,$01,$85,$0E,$A9,$30,$85,$0F
    .byte $20,$2A,$E3,$A0,$45,$90,$07,$A5,$B0,$29,$0E,$F0,$01,$88,$98,$FE
    .byte $40,$06,$4C,$24,$E2,$03,$42,$42,$05,$08,$09,$09,$42,$42,$03,$60
    .byte $BD,$40,$04,$29,$C0,$9D,$40,$04,$A9,$47,$20,$24,$E2,$CA,$A9,$40
    .byte $4C,$24,$E2,$FE,$40,$06,$10,$09,$BD,$40,$04,$30,$04,$5E,$20,$04
    .byte $60,$20,$51,$D4,$4C,$BA,$DE,$A5,$4A,$48,$A9,$1E,$85,$4A,$A9,$03
    .byte $85,$03,$A0,$48,$20,$8E,$DE,$B0,$15,$A6,$00,$A4,$03,$B9,$66,$95
    .byte $9D,$20,$04,$B9,$6A,$95,$A8,$20,$4C,$D3,$C6,$03,$10,$E4,$68,$85
    .byte $4A,$60,$99,$D9,$99,$D9,$0E,$0F,$0F,$0E,$20,$51,$D4,$FE,$40,$06
    .byte $BD,$40,$06,$C9,$0C,$90,$03,$5E,$20,$04,$60
b12_loc_957F:
    dec $0126,x
    beq b12_loc_9585
    rts
b12_loc_9585:
    lda #$00
    sta $09
    lda #$A0
    sta $08
b12_loc_958D:
    lda $04C0
    sta $0A
    lda $04E0
    sta $0B
    lda $0640,x
    inc $0640,x
    and #$03
    pha
    tay
    lda b12_dat_95CE,y
    sta $0126,x
    lda #$00
    sta $0136,x
    ldy #$4C
    jsr sub_DE62
    pla
    bcs b12_loc_95CD
    ldx $00
    tay
    lda b12_dat_95D2,y
    sta $0580,x
    tya
    ldy #$9B
    lsr a
    bcc b12_loc_95C5
    ldy #$DB
b12_loc_95C5:
    tya
    sta $0420,x
    jsr sub_DFEE
    clc
b12_loc_95CD:
    rts
b12_dat_95CE:
    .byte $6A,$88,$6A,$88
b12_dat_95D2:
    .byte $30,$48,$48,$30,$BD,$20,$04,$29,$08,$D0,$08,$FE,$26,$01,$A9,$A0
    .byte $9D,$20,$04,$AD,$40,$05,$C9,$03,$F0,$05,$C9,$04,$F0,$08,$60,$AC
    .byte $20,$05,$C0,$30,$90,$F8,$DE,$26,$01,$D0,$F3,$AD,$20,$05,$85,$08
    .byte $AD,$40,$05,$85,$09,$20,$8D,$95,$B0,$E4,$A9,$44,$85,$0B,$4C,$A1
    .byte $E0
b12_loc_9613:
    lda $0420,x
    and #$08
    beq b12_loc_9639
    lda #$93
    sta $0420,x
    lda #$A7
    sta $05A0,x
    lda #$04
    sta $05C0,x
    lda #$B8
    sta $0560,x
    lda #$00
    sta $0580,x
    jsr sub_E27B
    jmp b12_loc_96F5
b12_loc_9639:
    jsr sub_D545
    bcs b12_loc_9674
    lda $0640,x
    bmi b12_loc_9661
    jsr sub_D451
    bcc b12_loc_9661
    jsr sub_E272
    lda $0460,x
    sta $0106,x
    lda $0480,x
    sta $0116,x
    lda #$14
    sta $0640,x
    lda #$4D
    jmp sub_E224
b12_loc_9661:
    jsr sub_DEBA
    lda $0460,x
    cmp #$11
    bne b12_loc_9673
    lda $0480,x
    bne b12_loc_9673
    jmp b12_loc_96F5
b12_loc_9673:
    rts
b12_loc_9674:
    lsr $0420,x
    jmp sub_E0E3
b12_loc_967A:
    jsr sub_D545
    bcs b12_loc_9674
    dec $0640,x
    bpl b12_loc_9693
    dec $0400,x
    lda $0106,x
    sta $0460,x
    lda $0116,x
    sta $0480,x
b12_loc_9693:
    rts
b12_loc_9694:
    lda $0420,x
    and #$08
    beq b12_loc_96A3
    lda #$A0
    sta $0420,x
    inc $0126,x
b12_loc_96A3:
    ldy $04E0
    dey
    bne b12_loc_96B4
    lda $04C0
    cmp #$10
    bcc b12_loc_96B4
    cmp #$A8
    bcc b12_loc_96B5
b12_loc_96B4:
    rts
b12_loc_96B5:
    dec $0126,x
    bne b12_loc_96B4
    lda #$A8
    sta $08
    lda #$01
    sta $09
    jmp b12_loc_958D
    .byte $BD,$40,$04,$10,$09,$20,$E4,$E1,$A5,$0A,$C9,$C0,$B0,$01,$60,$A9
    .byte $01,$85,$6A,$05,$56,$85,$56,$A0,$0F,$B9,$10,$04,$C9,$50,$F0,$05
    .byte $A9,$00,$99,$30,$04,$88,$10,$F1,$A9,$72,$4C,$24,$E2
b12_loc_96F2:
    jmp sub_DEBA
b12_loc_96F5:
    ldy #$03
b12_loc_96F7:
    sty $02
    ldy #$51
    jsr sub_DE8E
    bcs b12_loc_9724
    ldy $02
    ldx $00
    lda b12_dat_9725,y
    sta $0420,x
    lda b12_dat_9729,y
    sta $0560,x
    lda #$00
    sta $0580,x
    lda #$22
    sta $05A0,x
    lda #$02
    sta $05C0,x
    ldx $4A
    dey
    bpl b12_loc_96F7
b12_loc_9724:
    rts
b12_dat_9725:
    .byte $90,$D0,$90,$D0
b12_dat_9729:
    .byte $59,$59,$B3,$B3
b12_loc_972D:
    lda $0420,x
    and #$08
    beq b12_loc_9743
    lda #$A0
    sta $0420,x
    lda #$B0
    sta $0106,x
    lda #$04
    sta $0116,x
b12_loc_9743:
    ldy $0640,x
    beq b12_loc_9758
    dey
    beq b12_loc_9766
    dey
    beq b12_loc_9781
    dey
    beq b12_loc_9758
    dey
    beq b12_loc_9766
    dey
    beq b12_loc_9766
    rts
b12_loc_9758:
    dec $0106,x
    bne b12_loc_9765
    dec $0116,x
    bpl b12_loc_9765
    inc $0640,x
b12_loc_9765:
    rts
b12_loc_9766:
    ldy $0126,x
    jsr b12_sub_979C
    bcs b12_loc_9765
    sta $0136,x
    inc $0126,x
    inc $0640,x
    lda planet
    bne b12_loc_9780
    lda #$06
    sta $0640,x
b12_loc_9780:
    rts
b12_loc_9781:
    ldy $0136,x
    lda $0420,y
    bpl b12_loc_9793
    lda $0400,y
    sec
    sbc #$53
    cmp #$05
    bcc b12_loc_9765
b12_loc_9793:
    lda #$3C
    sta $0106,x
    inc $0640,x
    rts

b12_sub_979C:
    lda $1A
    sta $08
    lda $1B
    sta $09
    clc
    lda $18
    adc b12_dat_97C9,y
    sta $0A
    lda $19
    adc #$00
    sta $0B
    ldy #$53
    jsr sub_DE62
    bcs b12_loc_97C8
    ldy $00
    lsr $B0
    lda #$20
    bcs b12_loc_97C3
    lda #$38
b12_loc_97C3:
    sta $0106,y
    tya
    clc
b12_loc_97C8:
    rts
b12_dat_97C9:
    .byte $B0,$40,$D0
b12_loc_97CC:
    jsr sub_E27B
    jsr sub_DEF7
    lsr $00
    bne b12_loc_980B
    lda $0420,x
    and #$08
    beq b12_loc_9810
    lda #$FD
    sta $05C0,x
    jsr sub_DEBA
    lda $0440,x
    bpl b12_loc_980A
    lda $0620,x
    cmp $0106,x
    bcc b12_loc_980A
    lda #$3C
    sta $0106,x
    lda $0420,x
    and #$F3
    sta $0420,x
    lda $B0
    and #$03
    tay
    lda b12_dat_98D0,y
    sta $0116,x
b12_loc_980A:
    rts
b12_loc_980B:
    lda #$56
    jmp sub_E224
b12_loc_9810:
    lda $0440,x
    bpl b12_loc_9838
    dec $0106,x
    bne b12_loc_980A
    lda $0126,x
    cmp #$03
    bcc b12_loc_9838
    lda #$00
    sta $0126,x
    sta $0136,x
    lda $0420,x
    ora #$04
    eor #$40
    sta $0420,x
    lda #$55
    jmp sub_E224
b12_loc_9838:
    ldy #$02
    lda $0540,x
    bmi b12_loc_985E
    cmp $1B
    bcc b12_loc_985E
    bne b12_loc_984C
    lda $0520,x
    cmp $1A
    bcc b12_loc_985E
b12_loc_984C:
    lda $0440,x
    bpl b12_loc_985C
    lda $0620,x
    cmp #$10
    bcc b12_loc_985E
    cmp #$58
    bcc b12_loc_9869
b12_loc_985C:
    ldy #$00
b12_loc_985E:
    sty $00
    lda $0440,x
    bpl b12_loc_988C
    tya
    jmp b12_loc_986D
b12_loc_9869:
    lda $B0
    and #$03
b12_loc_986D:
    sta $00
    lsr $0116,x
    bcc b12_loc_9878
    adc #$03
    sta $00
b12_loc_9878:
    lda $0116,x
    cmp #$0F
    bne b12_loc_988C
    lsr $B0
    lda $B0
    and #$03
    tay
    lda b12_dat_98D0,y
    sta $0116,x
b12_loc_988C:
    ldy $00
    lda b12_dat_98B0,y
    sta $0560,x
    lda b12_dat_98B8,y
    sta $0580,x
    lda b12_dat_98C0,y
    sta $05A0,x
    lda b12_dat_98C8,y
    sta $05C0,x
    lda b12_dat_98D4,y
    sta $0106,x
    inc $0400,x
    rts
b12_dat_98B0:
    .byte $9E,$00,$9E,$9E,$EC,$00,$EC,$EC
b12_dat_98B8:
    .byte $02,$03,$02,$02,$00,$01,$00,$00
b12_dat_98C0:
    .byte $76,$00,$8A,$8A,$61,$00,$9F,$9F
b12_dat_98C8:
    .byte $01,$00,$FE,$FE,$00,$00,$FF,$FF
b12_dat_98D0:
    .byte $F1,$F2,$F4,$F8
b12_dat_98D4:
    .byte $16,$16,$16,$16,$40,$40,$40,$40
b12_loc_98DC:
    lda $0136,x
    bne b12_loc_9900
    jsr sub_DEF1
    lsr $00
    bne b12_loc_98FB
    dec $0106,x
    beq b12_loc_98EE
    rts
b12_loc_98EE:
    inc $0126,x
    lda #$3C
    sta $0106,x
    lda #$53
    jmp sub_E224
b12_loc_98FB:
    lda #$56
    jmp sub_E224
b12_loc_9900:
    ldy $0136,x
    lda b12_tbl_9910,y
    sta $08
    lda b12_tbl_9915,y
    sta $09
    jmp ($08)
b12_tbl_9910:
    .byte <b12_loc_991A,<b12_loc_996B,<b12_loc_9971,<b12_loc_99C1,<b12_loc_99D5
b12_tbl_9915:
    .byte >b12_loc_991A,>b12_loc_996B,>b12_loc_9971,>b12_loc_99C1,>b12_loc_99D5
b12_loc_991A:
    jsr sub_DEF7
    lda $0460,x
    cmp #$04
    bcc b12_loc_996A
    lda $0440,x
    ora #$20
    sta $0440,x
    lda #$00
    sta $05C0,x
    jsr sub_E1BD
    lda $08
    jsr sub_E31A
    asl a
    rol $05C0,x
    asl a
    rol $05C0,x
    sta $05A0,x
    ldy $09
    bmi b12_loc_9958
    clc
    eor #$FF
    adc #$01
    sta $05A0,x
    lda $05C0,x
    eor #$FF
    sta $05C0,x
b12_loc_9958:
    lda #$00
    sta $0560,x
    lda #$03
    sta $0580,x
    lda #$40
    sta $0106,x
b12_loc_9967:
    inc $0136,x
b12_loc_996A:
    rts
b12_loc_996B:
    jsr b12_sub_99E4
    beq b12_loc_9967
    rts
b12_loc_9971:
    jsr sub_DEF7
    jsr sub_DFEE
    jsr sub_E1E4
    lda $0420,x
    asl a
    bmi b12_loc_998D
    lda $0B
    bpl b12_loc_99C0
    lda $0A
    cmp #$E0
    bcs b12_loc_99C0
    jmp b12_loc_9997
b12_loc_998D:
    lda $0B
    bmi b12_loc_99C0
    lda $0A
    cmp #$20
    bcc b12_loc_99C0
b12_loc_9997:
    clc
    lda $05A0,x
    eor #$FF
    adc #$01
    sta $05A0,x
    lda $05C0,x
    eor #$FF
    sta $05C0,x
    lda $0420,x
    sta $0420,x
    lda $0440,x
    eor #$64
    sta $0440,x
    lda #$40
    sta $0106,x
    inc $0136,x
b12_loc_99C0:
    rts
b12_loc_99C1:
    lda $0460,x
    cmp #$08
    bne b12_loc_996B
    lda $0420,x
    and #$FB
    sta $0420,x
    lda #$54
    jmp sub_E224
b12_loc_99D5:
    lda #$00
    sta $0136,x
    lda #$3C
    sta $0106,x
    lda #$53
    jmp sub_E224

b12_sub_99E4:
    jsr sub_DEF1
    lda $0106,x
    cmp #$21
    php
    bne b12_loc_99F7
    lda $0420,x
    eor #$40
    sta $0420,x
b12_loc_99F7:
    plp
    bcc b12_loc_9A0A
    lda $0560,x
    sbc #$18
    sta $0560,x
    lda $0580,x
    sbc #$00
    jmp b12_loc_9A17
b12_loc_9A0A:
    lda $0560,x
    adc #$18
    sta $0560,x
    lda $0580,x
    adc #$00
b12_loc_9A17:
    sta $0580,x
    dec $0106,x
    rts
    .byte $20,$F7,$DE,$BD,$60,$04,$F0,$12,$BD,$E0,$05,$30,$0E,$A9,$01,$9D
    .byte $06,$01,$FE,$26,$01,$A9,$53,$4C,$24,$E2,$60,$BD,$20,$04,$09,$10
    .byte $9D,$20,$04,$FE,$00,$04,$A9,$1C,$9D,$06,$01,$A0,$00,$20,$4C,$D3
    .byte $E6,$6A,$A0,$0F,$B9,$10,$04,$C9,$7A,$D0,$05,$A9,$00,$99,$30,$04
    .byte $88,$10,$F1,$4C,$54,$A4,$BD,$40,$04,$29,$EF,$9D,$40,$04,$20,$2F
    .byte $E0,$20,$B5,$E2,$A5,$A8,$C9,$02,$D0,$09,$BD,$20,$05,$C9,$92,$90
    .byte $12,$B0,$05,$DE,$06,$01,$D0,$0B,$20,$E3,$E0,$5E,$20,$04,$A9,$00
    .byte $20,$6F,$E3,$60
b12_loc_9A92:
    lda $0420,x
    and #$28
    bne b12_loc_9AA1
    lda $0440,x
    bmi b12_loc_9ABB
    jmp b12_loc_9B77
b12_loc_9AA1:
    eor $0420,x
    sta $0420,x
    lda $0440,x
    ora #$20
    sta $0440,x
    lda #$00
    lsr $B0
    bcc b12_loc_9AB7
    lda #$3C
b12_loc_9AB7:
    sta $0106,x
    rts
b12_loc_9ABB:
    lda $0106,x
    beq b12_loc_9AC4
    dec $0106,x
    rts
b12_loc_9AC4:
    lda $0440,x
    and #$DF
    sta $0440,x
    lda $0460,x
    beq b12_loc_9AE0
    jsr sub_D451
    jsr sub_D545
    bcs b12_loc_9AE1
    lda $0460,x
    cmp #$02
    bcs b12_loc_9AE4
b12_loc_9AE0:
    rts
b12_loc_9AE1:
    inc $0400,x
b12_loc_9AE4:
    jsr sub_E27B
b12_loc_9AE7:
    ldy $0400,x
    iny
    tya
    jmp sub_E224
b12_loc_9AEF:
    jmp b12_loc_9B77
b12_loc_9AF2:
    lda $0440,x
    bpl b12_loc_9AEF
    jsr sub_D451
    jsr sub_D545
    bcs b12_loc_9AE7
    lda $0460,x
    cmp #$03
    bcs b12_loc_9B09
    jmp sub_E27B
b12_loc_9B09:
    cmp #$04
    bne b12_loc_9B15
    lda $0480,x
    bne b12_loc_9B15
    jmp b12_loc_9BB3
b12_loc_9B15:
    rts
b12_loc_9B16:
    lda $0420,x
    and #$20
    beq b12_loc_9B2C
    dec $0106,x
    bne b12_loc_9B2B
    ldy $0400,x
    dey
b12_loc_9B26:
    dey
    tya
    jmp sub_E224
b12_loc_9B2B:
    rts
b12_loc_9B2C:
    lda $05E0,x
    bmi b12_loc_9B55
    jsr sub_E2B5
    jsr sub_D451
    jsr sub_D545
    bcc b12_loc_9B41
    lda #$00
    sta $0116,x
b12_loc_9B41:
    inc $0116,x
    lda $0116,x
    cmp #$20
    bcc b12_loc_9B2B
    lda #$00
    sta $0116,x
    ldy $0400,x
    bne b12_loc_9B26
b12_loc_9B55:
    lda $0440,x
    and #$EF
    sta $0440,x
    lda #$03
    sta $05E0,x
    lda #$B4
    sta $0106,x
    lda $0420,x
    ora #$20
    sta $0420,x
    jsr sub_E0E3
    ldy #$60
    jmp sub_DE8E
b12_loc_9B77:
    sec
    lda $04C0,x
    sbc $18
    tay
    lda $04E0,x
    sbc $19
    bpl b12_loc_9B91
    cpy #$C0
    bcs b12_loc_9B91
    lda #$00
    sta $0420,x
    sta a:$F6,x
b12_loc_9B91:
    rts
b12_loc_9B92:
    lda $0420,x
    and #$08
    beq b12_loc_9BA0
    eor $0420,x
    sta $0420,x
    rts
b12_loc_9BA0:
    lda $0440,x
    bpl b12_loc_9BAC
    jsr sub_DEF1
    lsr $00
    beq b12_loc_9BB2
b12_loc_9BAC:
    jsr sub_E0E3
    lsr $0420,x
b12_loc_9BB2:
    rts
b12_loc_9BB3:
    ldy $0400,x
    clc
    lda $0520,x
    adc $9BCF,y
    sta $08
    lda $0540,x
    adc #$00
    sta $09
    lda $0420,x
    asl a
    bpl b12_loc_9BDD
    sec
    lda $04C0,x
b12_dat_9BD0:
    sbc b12_dat_9BD0,y
    sta $0A
    lda $04E0,x
b12_dat_9BD8:
    sbc #$00
b12_dat_9BDA:
    jmp b12_loc_9BEA
b12_loc_9BDD:
    lda $04C0,x
    adc b12_dat_9BD0,y
    sta $0A
    lda $04E0,x
    adc #$00
b12_loc_9BEA:
    sta $0B
    lda b12_dat_9BD0+1,y
    tay
    jsr sub_DE62
    bcc b12_loc_9BF6
    rts
b12_loc_9BF6:
    ldy $0400,x
    lda $0420,x
    and #$40
    ldx $00
    ora $0420,x
    sta $0420,x
    and #$40
    sta $0440,x
    lda b12_dat_9BD0+7,y
    sta $0560,x
    lda b12_dat_9BD8,y
    sta $0580,x
    lda b12_dat_9BD8+1,y
    sta $05A0,x
    lda b12_dat_9BDA,y
    sta $05C0,x
    lda #$1A
    jmp queue_sound
    .byte $01,$0E,$5B,$00,$0D,$0F,$5F,$00,$00,$01,$00,$00,$B5,$00,$4B,$FF
b12_loc_9C38:
    lda $0460,x
    cmp #$03
    bne b12_loc_9C69
    lda #$40
    sta $0560,x
    lda #$80
    sta $05A0,x
    lda #$00
    sta $05C0,x
    sta $0580,x
    jsr sub_DEEB
    lda #$00
    sta $0480,x
    lda $0440,x
    bpl b12_loc_9C65
    lda $0620,x
    cmp #$28
    bcs b12_loc_9C69
b12_loc_9C65:
    lsr $0420,x
    rts
b12_loc_9C69:
    inc $0640,x
    lda $0640,x
    and #$0F
    bne b12_loc_9C7B
    lda $0420,x
    eor #$40
    sta $0420,x
b12_loc_9C7B:
    rts
b12_loc_9C7C:
    jsr sub_E272
    lda $0106,x
    beq b12_loc_9C94
    dec $0106,x
    jsr b12_sub_9D1F
    lsr $00
    bne b12_loc_9C8F
    rts
b12_loc_9C8F:
    lda #$65
    jmp sub_E224
b12_loc_9C94:
    ldy $0640,x
    dey
    beq b12_loc_9CC5
    dey
    beq b12_loc_9CC5
    dey
    bne b12_loc_9CA3
    jmp b12_loc_9CEF
b12_loc_9CA3:
    jsr sub_E1BD
    lda $08
    jsr sub_E31A
    cmp #$11
    bcs b12_loc_9CB8
    ldy #$00
    lsr $B0
    bcs b12_loc_9CBF
    iny
    bcc b12_loc_9CBF
b12_loc_9CB8:
    ldy #$02
    lda $09
    bmi b12_loc_9CBF
    iny
b12_loc_9CBF:
    tya
    asl a
    asl a
    sta $0136,x
b12_loc_9CC5:
    lda $B0
    and #$03
    clc
    adc $0136,x
    tay
    lda b12_dat_9CDF,y
    ora #$08
    jsr sub_E3C1
    lda #$1E
    sta $0106,x
    inc $0640,x
    rts
b12_dat_9CDF:
    .byte $01,$02,$03,$02,$05,$06,$07,$06,$07,$00,$01,$00,$03,$04,$05,$04
b12_loc_9CEF:
    lda #$00
    sta $0640,x
    sta $05A0,x
    sta $05C0,x
    jsr sub_E27B
    lda #$10
    sta $0C
    sta $0D
    lda #$00
    sta $0E
    lda #$30
    sta $0F
    jsr sub_E32A
    bcc b12_loc_9D15
    lda #$64
    jmp sub_E224
b12_loc_9D15:
    lda #$00
    sta $0136,x
    lda #$63
    jmp sub_E224

b12_sub_9D1F:
    jsr sub_DEF1
    lda $05E0,x
    bmi b12_loc_9D7E
    lda stage_in_planet
    lsr a
    tay
    lda b12_dat_9D8A,y
    cmp $0520,x
    bcs b12_loc_9D3B
    lda b12_dat_9D8C,y
    cmp $0520,x
    bcs b12_loc_9D3E
b12_loc_9D3B:
    sta $0520,x
b12_loc_9D3E:
    jsr sub_E30D
    pha
    lda $0420,x
    asl a
    bmi b12_loc_9D62
    pla
    bmi b12_loc_9D6B
    bne b12_loc_9D52
    cpy #$F5
    bcs b12_loc_9D52
    rts
b12_loc_9D52:
    lda $18
    adc #$F4
    sta $04C0,x
    lda $19
    adc #$00
    sta $04E0,x
    sec
    rts
b12_loc_9D62:
    pla
    bmi b12_loc_9D6D
    bne b12_loc_9D6B
    cpy #$10
    bcc b12_loc_9D6D
b12_loc_9D6B:
    clc
    rts
b12_loc_9D6D:
    clc
    lda $18
    adc #$10
    sta $04C0,x
    lda $19
    adc #$00
b12_dat_9D79:
    sta $04E0,x
    sec
    rts
b12_loc_9D7E:
    pla
    pla
    lda #$65
    jsr sub_E224
    ldy #$60
    jmp sub_DE8E
b12_dat_9D8A:
    .byte $28,$02
b12_dat_9D8C:
    .byte $98,$84
b12_loc_9D8E:
    lda $0420,x
    and #$08
    bne b12_loc_9E06
    lda $0420,x
    ora #$04
    sta $0420,x
    lda #$06
    sta $0146,x
    lda #$00
    sta $0560,x
    lda #$02
    sta $0580,x
    lda $0460,x
    ora $0480,x
    bne b12_loc_9DC8
    ldy #$61
    jsr sub_DE8E
    lda $0136,x
    inc $0136,x
    and #$07
    bne b12_loc_9DC8
    lda #$25
    jsr queue_sound
b12_loc_9DC8:
    ldy $0640,x
    bmi b12_loc_9E20
    jsr b12_sub_9D1F
    bcs b12_loc_9DF1
    jsr sub_E1E4
    lda $0420,x
    asl a
    bmi b12_loc_9DE6
    lda $0B
    bpl b12_loc_9DF0
    lda $0A
    cmp #$C8
    bcc b12_loc_9DF1
    rts
b12_loc_9DE6:
    lda $0B
    bmi b12_loc_9DF0
    lda $0A
    cmp #$38
    bcs b12_loc_9DF1
b12_loc_9DF0:
    rts
b12_loc_9DF1:
    dec $0146,x
    lda $0420,x
    and #$DB
    sta $0420,x
    ldy #$60
    jsr sub_DE8E
    lda #$62
    jmp sub_E224
b12_loc_9E06:
    eor $0420,x
    sta $0420,x
    lda #$FC
    sta $0640,x
    lda stage_in_planet
    lsr a
    bne b12_loc_9E1A
    lda #$01
    bne b12_loc_9E1C
b12_loc_9E1A:
    lda #$78
b12_loc_9E1C:
    sta $0106,x
    rts
b12_loc_9E20:
    jsr sub_DEF1
    dec $0106,x
    lda stage_in_planet
    lsr a
    bne b12_loc_9E48
    lda $0106,x
    bne b12_loc_9E47
    inc $0640,x
    ldy $0640,x
    beq b12_loc_9DF1
    lda b12_loc_9D6D+9,y
    sta $0106,x
    lda b12_dat_9D79,y
    sta $0520,x
    jsr sub_E2A4
b12_loc_9E47:
    rts
b12_loc_9E48:
    lda $0420,x
    ora #$20
    sta $0420,x
    lda $0106,x
    bne b12_loc_9E47
    lda $18
    adc #$10
    sta $04C0,x
    lda $19
    adc #$01
    sta $04E0,x
    lda #$00
    sta $0640,x
    lda $0420,x
    and #$DF
    sta $0420,x
    jmp sub_E27B
    .byte $E0,$C0,$40,$98,$28,$50
b12_loc_9E79:
    jsr sub_DEF7
    ldy #$65
    lda $05E0,x
    bmi b12_loc_9EB2
    ldy $0460,x
    cpy #$06
    bcs b12_loc_9EA8
    dey
    bne b12_loc_9E92
    lda $0480,x
    beq b12_loc_9E93
b12_loc_9E92:
    rts
b12_loc_9E93:
    ldy #$6F
    jsr sub_DE8E
    bcs b12_loc_9E92
    lda $0420,x
    and #$40
    ldx $00
    ora $0420,x
    sta $0420,x
    rts
b12_loc_9EA8:
    lda $B0
    lsr a
    bcc b12_loc_9EB2
    lda #$62
    jmp sub_E224
b12_loc_9EB2:
    lda #$00
    sta $0136,x
    lda #$63
    jmp sub_E224
    .byte $BD,$E0,$05,$30,$2A,$BD,$20,$04,$09,$04,$9D,$20,$04,$BD,$60,$04
    .byte $D0,$03,$4C,$1F,$9D,$BD,$20,$04,$29,$FB,$9D,$20,$04,$BD,$06,$01
    .byte $38,$E9,$08,$B0,$02,$A9,$00,$9D,$06,$01,$A9,$62,$4C,$24,$E2,$BD
    .byte $40,$04,$29,$EF,$9D,$40,$04,$A9,$80,$9D,$A0,$05,$A9,$FF,$9D,$C0
    .byte $05,$20,$2F,$E0,$FE,$16,$01,$BD,$16,$01,$C9,$40,$B0,$01,$60,$A0
    .byte $60,$20,$8E,$DE,$20,$E3,$E0,$A9,$00,$4C,$6F,$E3
b12_loc_9F18:
    lda $0440,x
    bmi b12_loc_9F20
    jmp b12_loc_9B77
b12_loc_9F20:
    lda $0460,x
    cmp #$0D
    bne b12_loc_9F2C
    lda $0480,x
    beq b12_loc_9F2D
b12_loc_9F2C:
    rts
b12_loc_9F2D:
    ldy #$61
    jmp sub_DE8E
b12_loc_9F32:
    lda $0420,x
    and #$08
    beq b12_loc_9F47
    lda #$A0
    sta $0420,x
    clc
    lda stage_in_planet
    adc #$69
    tay
    jmp sub_D333
b12_loc_9F47:
    jsr sub_E2D9
    bcc b12_loc_9F50
    lsr $0420,x
b12_loc_9F4F:
    rts
b12_loc_9F50:
    lda $0640,x
    inc $0640,x
    and #$7F
    bne b12_loc_9F4F
    lda #$68
    ldy #$03
    jsr sub_E251
    cmp #$02
    bcs b12_loc_9F4F
    inc $0116,x
    lda $0116,x
    and #$03
    sta $00
    jsr sub_EFB8
    lda $0520
    sbc #$20
    and #$F8
    sta $08
    lda $0540
    sbc #$00
    sta $09
    ldy #$68
    jmp sub_DE62
b12_loc_9F87:
    jsr sub_E2CA
    bcc b12_loc_9F90
    lsr $0420,x
b12_loc_9F8F:
    rts
b12_loc_9F90:
    lda $0420,x
    and #$20
    beq b12_loc_9FC7
    lda #$B3
    sta $0420,x
    lda #$FC
    sta $05C0,x
    lda #$01
    sta $2F
    lda #$10
    sta $30
    jsr sub_DF2A
    lda $06
    beq b12_loc_9F8F
    cmp #$01
    beq b12_loc_9FBF
    cmp #$07
    beq b12_loc_9FBF
    lda #$04
    sta $0B
    jmp sub_E0AA
b12_loc_9FBF:
    lda #$93
    sta $0420,x
    jmp sub_E27B
b12_loc_9FC7:
    ldy $0460,x
    cpy #$0A
    bne b12_loc_9F8F
    lda #$6A
    jmp sub_E224
b12_loc_9FD3:
    lda $0440,x
    bmi b12_loc_9FDC
    lsr $0420,x
    rts
b12_loc_9FDC:
    jsr sub_DEF7
    lsr $00
    beq b12_loc_9FEB
b12_loc_9FE3:
    inc $0400,x
    lda #$21
    jmp queue_sound
b12_loc_9FEB:
    ldy $0460,x
    lda b13_dat_A058,y
    sta $0560,x
    lda $0136,x
    beq b12_loc_9FFE
    dec $0136,x
    bpl $A014
b12_loc_9FFE:
    .byte $BD,$16   ; lda $0116,x  (continues in bank 13)
