; ========================================================================
; PRG bank 15 (8 KB)  file offset $1E010  runs at $E000-$FFFF  [fixed]
; ========================================================================
.segment "PRG15"

    .byte $C0,$04   ; operand bytes of the instruction at $DFFF (end of bank 14)
    sbc $0580,x
    sta $04C0,x
    lda $04E0,x
    sbc #$00
    sta $04E0,x
    jmp loc_E02E

sub_E013:
    clc
    lda $04A0,x
    adc $0560,x
    sta $04A0,x
    lda $04C0,x
    adc $0580,x
    sta $04C0,x
    lda $04E0,x
    adc #$00
    sta $04E0,x
loc_E02E:
    rts

sub_E02F:
    lda #$00
    sta $00
    lda $05C0,x
    bpl loc_E03A
    dec $00
loc_E03A:
    sec
    lda $0500,x
    sbc $05A0,x
    sta $0500,x
    lda $0520,x
    sbc $05C0,x
    sta $0520,x
    tay
    lda $0540,x
    sta $01
    sbc $00
    sta $0540,x
    cmp $01
    bne loc_E060
    cpy #$F0
    bcc loc_E088
loc_E060:
    lda $05C0,x
    bpl loc_E06F
    lda #$F0
    sta $00
    lda #$FF
    sta $01
    bne loc_E077
loc_E06F:
    lda #$10
    sta $00
    lda #$00
    sta $01
loc_E077:
    sec
    lda $0520,x
    sbc $00
    sta $0520,x
    lda $0540,x
    sbc $01
    sta $0540,x
loc_E088:
    lda $0420,x
    and #$10
    beq loc_E0A0
    sec
    lda $05A0,x
    sbc $32
    sta $05A0,x
    lda $05C0,x
    sbc $33
    sta $05C0,x
loc_E0A0:
    rts
    .byte $18,$BD,$00,$05,$65,$0A,$9D,$00,$05

sub_E0AA:
    lda $0520,x
    adc $0B
    bcs loc_E0B5
    cmp #$F0
    bcc loc_E0B8
loc_E0B5:
    adc #$10
    sec
loc_E0B8:
    sta $0520,x
    lda $0540,x
    adc #$00
    sta $0540,x
    rts

sub_E0C4:
    sec
    lda $0500,x
    sbc $0A
    sta $0500,x

sub_E0CD:
    lda $0520,x
    sbc $0B
    bcs loc_E0D7
    sbc #$0F
    clc
loc_E0D7:
    sta $0520,x
    lda $0540,x
    sbc #$00
    sta $0540,x
    rts

sub_E0E3:
    lda prg_bank_8000
    pha
    lda prg_bank_A000
    pha
    lda #$01
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b01_sub_9192
    jmp loc_D343

sub_E0F6:
    lda $0540
    sta $09
    lda $0520
    sta $08
    lda $04E0
    sta $0B
    lda $04C0
    sta $0A

sub_E10A:
    lda $0540,x
    sta $0D
    lda $0520,x
    sta $0C
    lda $04E0,x
    sta $0F
    lda $04C0,x
    sta $0E
    inc $09
    inc $0B
    inc $0D
    inc $0F
    ldy #$00
    lda $08
    sec
    sbc $0C
    sta $0C
    lda $09
    sbc $0D
    sta $0D
    bcs loc_E146
    eor #$FF
    sta $0D
    clc
    lda $0C
    eor #$FF
    adc #$01
    sta $0C
    ldy #$04
loc_E146:
    lda $0A
    sec
    sbc $0E
    sta $0E
    lda $0B
    sbc $0F
    sta $0F
    bcs loc_E164
    eor #$FF
    sta $0F
    clc
    lda $0E
    eor #$FF
    adc #$01
    sta $0E
    iny
    iny
loc_E164:
    tya
    asl a
    tay
    sec
    lda $0E
    sbc $0C
    lda $0F
    sbc $0D
    bcc loc_E18D
    cpy #$04
    beq loc_E17A
    cpy #$0C
    bne loc_E17C
loc_E17A:
    iny
    iny
loc_E17C:
    lsr $0F
    ror $0E
    sec
    lda $0E
    sbc $0C
    lda $0F
    sbc $0D
    bcs loc_E1A6
    bcc loc_E1A5
loc_E18D:
    tya
    beq loc_E194
    cpy #$08
    bne loc_E196
loc_E194:
    iny
    iny
loc_E196:
    lsr $0D
    ror $0C
    sec
    lda $0C
    sbc $0E
    lda $0D
    sbc $0F
    bcs loc_E1A6
loc_E1A5:
    iny
loc_E1A6:
    lda dat_E1AA,y
    rts
dat_E1AA:
    .byte $02,$03,$04,$03,$04,$05,$06,$05,$02,$01,$00,$01,$00,$07,$06,$07

sub_E1BA:
    jsr sub_E1E4

sub_E1BD:
    sec
    lda $0520
    sbc $0520,x
    sta $08
    lda $0540
    sbc $0540,x
    sta $09
    lda $0540
    cmp $0540,x
    beq loc_E1E3
    sec
    lda $08
    sbc #$10
    sta $08
    lda $09
    sbc #$00
    sta $09
loc_E1E3:
    rts

sub_E1E4:
    sec
    lda $04C0
    sbc $04C0,x
    sta $0A
    lda $04E0
    sbc $04E0,x
    sta $0B
    rts

sub_E1F6:
    jsr sub_E1BA
    lda $09
    bpl loc_E20E
    clc
    lda $08
    eor #$FF
    adc #$01
    sta $08
    lda $09
    eor #$FF
    adc #$00
    sta $09
loc_E20E:
    lda $0B
    bpl loc_E223
    clc
    lda $0A
    eor #$FF
    adc #$01
    sta $0A
    lda $0B
    eor #$FF
    adc #$00
    sta $0B
loc_E223:
    rts

sub_E224:
    cmp $0400,x
    beq loc_E234
    sta $0400,x
    lda #$00
    sta $0480,x
    sta $0460,x
loc_E234:
    rts

sub_E235:
    sta $01
    ldy #$00
    sty $00
    ldy #$0F
loc_E23D:
    lda $0430,y
    bpl loc_E24B
    lda $0410,y
    cmp $01
    bne loc_E24B
    inc $00
loc_E24B:
    dey
    bpl loc_E23D
    lda $00
    rts

sub_E251:
    sta $01
    sty $02
    lda #$00
    sta $00
    ldy #$0F
loc_E25B:
    lda $0430,y
    bpl loc_E26C
    sec
    lda $0410,y
    sbc $01
    cmp $02
    bcs loc_E26C
    inc $00
loc_E26C:
    dey
    bpl loc_E25B
    lda $00
    rts

sub_E272:
    jsr sub_E1E4
    lda $0B
    bpl loc_E28A
    bmi loc_E29B

sub_E27B:
    jsr sub_E1E4
    lda $0B
    bmi sub_E293
    lda $0420,x
    and #$BF
    sta $0420,x
loc_E28A:
    lda $0440,x
    and #$BF
    sta $0440,x
    rts

sub_E293:
    lda $0420,x
    ora #$40
    sta $0420,x
loc_E29B:
    lda $0440,x
    ora #$40
    sta $0440,x
    rts

sub_E2A4:
    lda $0440,x
    eor #$40
    sta $0440,x

sub_E2AC:
    lda $0420,x
    eor #$40
    sta $0420,x
    rts

sub_E2B5:
    lda $0460,x
    and #$01
    beq loc_E2C9
    lda $0480,x
    bne loc_E2C9
    lda $0440,x
    eor #$40
    sta $0440,x
loc_E2C9:
    rts

sub_E2CA:
    clc
    lda $0420,x
    and #$08
    bne loc_E2D8
    lda $0440,x
    bmi loc_E2D8
    sec
loc_E2D8:
    rts

sub_E2D9:
    lda $1C
    lsr a
    bcc loc_E2ED
    sec
    lda $0520,x
    sbc $1A,x
    tay
    lda $0540,x
    sbc $1B
    jmp loc_E2F9
loc_E2ED:
    sec
    lda $04C0,x
    sbc $18
    tay
    lda $04E0,x
    sbc $19
loc_E2F9:
    beq loc_E309
    cmp #$FF
    beq loc_E306
    cmp #$01
    bne loc_E30B
    cpy #$88
    rts
loc_E306:
    tya
    bpl loc_E30B
loc_E309:
    clc
    rts
loc_E30B:
    sec
    rts

sub_E30D:
    sec
    lda $04C0,x
    sbc $18
    tay
    lda $04E0,x
    sbc $19
    rts

sub_E31A:
    ora #$00
    bpl loc_E323
    clc
    eor #$FF
    adc #$01
loc_E323:
    rts

sub_E324:
    jsr sub_E1E4
    jmp loc_E342

sub_E32A:
    jsr sub_E1BA
    ldy $09
    beq loc_E33C
    iny
    bne loc_E36D
    lda $08
    adc $0C
    bcc loc_E36D
    bcs loc_E342
loc_E33C:
    lda $0D
    cmp $08
    bcc loc_E36D
loc_E342:
    ldy $0B
    beq loc_E35A
    iny
    bne loc_E36D
    lda $0420,x
    and #$40
    bne loc_E355
    lda $0E
    adc $0A
    rts
loc_E355:
    lda $0F
    adc $0A
    rts
loc_E35A:
    lda $0420,x
    and #$40
    bne loc_E366
    lda $0F
    cmp $0A
    rts
loc_E366:
    lda $0E
    cmp $0A
    rts
    .byte $38,$60
loc_E36D:
    clc
    rts

; (not executed during recorded play)
sub_E36F:
    sta $0640,x
    lda #$A8
    sta $0420,x
    lda #$6C
    jmp sub_E224

sub_E37C:
    lda $0136,x
    and #$07
    tay
    clc
    lda $B0
    and #$01
    adc dat_E3A9,y
    tay
    lda $1A
    adc dat_E3B1,y
    sta $08
    lda $1B
    adc #$00
    sta $09
    lda $18
    adc dat_E3B9,y
    sta $0A
    lda $19
    adc #$00
    sta $0B
    inc $0136,x
    rts
dat_E3A9:
    .byte $02,$00,$06,$04,$00,$02,$06,$00
dat_E3B1:
    .byte $00,$00,$50,$A0,$D0,$D0,$A0,$50
dat_E3B9:
    .byte $40,$C0,$FF,$FF,$C0,$40,$00,$00

sub_E3C1:
    pha
    and #$07
    cmp #$04
    lda $0420,x
    and #$BF
    bcc loc_E3CF
    ora #$40
loc_E3CF:
    sta $0420,x
    pla
    tay
    lda dat_E3DB,y
    tay
    jmp sub_D34C
dat_E3DB:
    .byte $11,$12,$13,$14,$15,$14,$13,$12,$16,$17,$18,$19,$1A,$19,$18,$17
    .byte $2C,$2D,$2E,$2F,$30,$2F,$2E,$2D,$09,$0A,$0B,$0C,$0D,$0C,$0B,$0A
loc_E3FB:
    rts

sub_E3FC:
    ldx $0400
    lda $0460
    cmp dat_E539,x
    bne loc_E3FB
    lda $0480
    bne loc_E3FB
    lda $0400
    cmp #$13
    bne sub_E41B
    lda $B3
    beq loc_E3FB
    ldy #$05
    bne loc_E426

sub_E41B:
    ldy #$04
loc_E41D:
    lda $0420,y
    bpl loc_E426
    dey
    bne loc_E41D
    rts
loc_E426:
    lda $0420
    and #$40
    pha
    sta $0440,y
    ora #$80
    sta $0420,y
    ldx $0400
    lda dat_E559,x
    sta $0400,y
    tax
    cpx #$22
    bne loc_E454
    clc
    lda #$2A
    adc $1E
    tax
    inc $1E
    lda $1E
    cmp #$03
    bcc loc_E454
    lda #$00
    sta $1E
loc_E454:
    lda dat_E559,x
    pha
    and #$7F
    sta $01
    pla
    lsr a
    sta $00
    pla
    eor $00
    and #$40
    beq loc_E47B
    sec
    lda $04C0
    sbc $01
    sta $04C0,y
    lda $04E0
    sbc #$00
    sta $04E0,y
    jmp loc_E48C
loc_E47B:
    clc
    lda $04C0
    adc $01
    sta $04C0,y
    lda $04E0
    adc #$00
    sta $04E0,y
loc_E48C:
    ldx $0400,y
    cpx #$21
    beq loc_E4A7
    cpx #$24
    bne loc_E4C0
    lda $0420,y
    eor #$40
    sta $0420,y
    lda $0440,y
    eor #$40
    sta $0440,y
loc_E4A7:
    clc
    lda #$2A
    adc $1E
    cpx #$24
    bne loc_E4B3
    clc
    adc #$03
loc_E4B3:
    tax
    inc $1E
    lda $1E
    cmp #$03
    bcc loc_E4C0
    lda #$00
    sta $1E
loc_E4C0:
    lda dat_E566,x
    php
    and #$7F
    sta $01
    plp
    bpl loc_E4E4
    sec
    lda $0520
    sbc $01
    bcs loc_E4D6
    sbc #$0F
    clc
loc_E4D6:
    sta $0520,y
    lda $0540
    sbc #$00
    sta $0540,y
    jmp sub_E4FE
loc_E4E4:
    clc
    lda $0520
    adc $01
    bcs loc_E4F0
    cmp #$F0
    bcc loc_E4F3
loc_E4F0:
    adc #$10
    sec
loc_E4F3:
    sta $0520,y
    lda $0540
    adc #$00
    sta $0540,y

sub_E4FE:
    ldx $0400,y
    lda dat_E586,x
    sta $0560,y
    lda dat_E595,x
    sta $0580,y
    lda dat_E5A4,x
    sta $05A0,y
    lda dat_E5B3,x
    sta $05C0,y
    lda dat_E5C2,x
    sta $05E0,y
    lda #$00
    sta $0640,y
    sta $04A0,y
    sta $0500,y
    sta $0460,y
    sta $0480,y
    lda dat_E576,x
    beq loc_E538
    jsr queue_sound
loc_E538:
    rts
dat_E539:
    .byte $FF,$FF,$FF,$04,$03,$03,$02,$02,$03,$04,$FF,$FF,$04,$FF,$FF,$FF
    .byte $FF,$01,$01,$00,$02,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
dat_E559:
    .byte $FF,$FF,$FF,$21,$20,$25,$23,$23,$26,$22,$FF,$FF,$24
dat_E566:
    .byte $2C,$FF,$FF,$FF,$28,$27,$2A,$29,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
dat_E576:
    .byte $FF,$FF,$FF,$0E,$08,$86,$0E,$89,$0E,$10,$08,$0A,$8B,$86,$83,$89
dat_E586:
    .byte $87,$89,$92,$04,$07,$88,$00,$04,$83,$04,$89,$86,$8C,$03,$00
dat_E595:
    .byte $06,$16,$14,$14,$16,$14,$16,$16,$14,$14,$16,$13,$00,$00,$1D
dat_E5A4:
    .byte $1E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
dat_E5B3:
    .byte $00,$00,$04,$02,$00,$04,$02,$04,$04,$02,$02,$00,$00,$00,$00
dat_E5C2:
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$02,$04,$00,$00,$04,$00,$00,$FE,$00,$00,$00,$00,$00
    .byte $02,$01,$01,$02,$01,$02,$02,$02,$02,$02,$02,$00,$00,$00,$00

sub_E5F1:
    ldx #$01
loc_E5F3:
    stx $4A
    lda $0420,x
    bpl loc_E614
    ldy $0400,x
    cpy #$20
    bcc loc_E614
    lda loc_ECFF+16,y
    sta $08
    lda dat_ED2F,y
    sta $09
    lda #$E6
    pha
    lda #$13
    pha
    jmp ($08)
loc_E614:
    ldx $4A
    inx
    cpx #$0B
    bne loc_E5F3
    rts
loc_E61C:
    lda $B2
    lsr a
    tay
    lda $0640,x
    beq loc_E636
    cpy #$05
    beq loc_E62E
    cmp dat_E762,y
    bcs loc_E633
loc_E62E:
    lda $0440,x
    bmi loc_E636
loc_E633:
    lsr $0420,x
loc_E636:
    ldy $0400,x
    lda dat_E72C,y
    tay
    clc
    lda $0560,x
    adc dat_E756,y
    sta $0560,x
    lda $0580,x
    adc dat_E759,y
    sta $0580,x
    clc
    lda $05A0,x
    adc dat_E75C,y
    sta $05A0,x
    lda $05C0,x
    adc dat_E75F,y
    sta $05C0,x
    inc $0640,x
loc_E666:
    jsr sub_DEBA
    lda $04C0,x
    and #$F0
    sta $08
    lda $04E0,x
    sta $09
    lda $0520,x
    and #$F0
    sta $0A
    lda $0540,x
    sta $0B
    lda #$00
    sta $00
    jsr sub_DC51
    lda $00
    bne loc_E68D
    rts
loc_E68D:
    sty $01
    lda area
    and #$FC
    asl a
    sta $02
    lda $07C0,y
    and #$07
    ora $02
    tax
    lda dat_E767,x
    beq loc_E6C4
    cmp stage_in_planet
    beq loc_E6C4
    tya
    pha
    ldx $4A
    stx $02
    lda #$2D
    jsr sub_D637
    pla
    tay
    ldx $4A
    clc
    lda $05E0,x
    adc $07E0,y
    cmp #$02
    bcs loc_E6C5
    sta $07E0,y
loc_E6C4:
    rts
loc_E6C5:
    lda #$00
    sta $07E0,y
    lda $07C0,y
    and #$7F
    sta $07C0,y
    lda planet
    sta prg_bank_8000
    jsr apply_prg_banks
    sty $00
    lda stage_in_planet
    asl a
    asl a
    asl a
    asl a
    asl a
    ora $00
    tax
    lda $987E,x
    beq loc_E731
    tax
    cmp #$02
    bne loc_E6F5
    lda $B2
    cmp #$08
    bcs loc_E731
loc_E6F5:
    lda dat_E78E,x
    sta $00
    ldx #$07
    lda $0420,x
    bpl loc_E707
    inx
    lda $0420,x
    bmi loc_E731
loc_E707:
    lda $00
    sta $0400,x
    lda #$00
    sta $0440,x
    jsr sub_EDEB
    lda #$88
    sta $0420,x
    lda $08
    ora #$08
    sta $04C0,x
    lda $09
    sta $04E0,x
    lda $0A
    ora #$08
    sta $0520,x
dat_E72C:
    lda $0B
    sta $0540,x
loc_E731:
    jsr sub_ED8A
    jsr select_game_banks
    lda #$89
    sta $02
    lda #$03
    sta $01
    lda #$00
    sta $03
    jsr b13_sub_AD9C
    lda #$2A
    jsr queue_sound
    rts
    .byte $00,$00,$01,$00,$00,$00,$00,$00,$00,$02
dat_E756:
    .byte $40,$00,$00
dat_E759:
    .byte $00,$00,$00
dat_E75C:
    .byte $00,$40,$C0
dat_E75F:
    .byte $00,$00,$FF
dat_E762:
    .byte $08,$0C,$10,$14,$1E
dat_E767:
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF
    .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$00,$00,$FF,$FF,$FF,$FF
    .byte $FF,$03,$00,$00,$00,$00,$00
dat_E78E:
    .byte $00,$30,$30,$31,$32,$BD,$60,$04,$C9,$02,$D0,$05,$A9,$03,$9D,$60
    .byte $04,$C9,$05,$D0,$05,$A9,$03,$9D,$60,$04,$60
loc_E7A9:
    lda $B2
    lsr a
    tay
    lda $0640,x
    beq loc_E7BF
    cpy #$05
    beq loc_E7BF
    cmp dat_E762,y
    bcc loc_E7BF
    lsr $0420,x
    rts
loc_E7BF:
    lda $0460,x
    cmp #$03
    bne loc_E7CB
    lda #$00
    sta $0480,x
loc_E7CB:
    ldy $0400,x
    lda $0640,x
    pha
    cmp loc_E835+14,y
    bne loc_E7DF
    lda $0420,x
    eor #$40
    sta $0420,x
loc_E7DF:
    cpy #$23
    bne loc_E7F1
    pla
    pha
    cmp #$2D
    bne loc_E7F1
    lda $0420,x
    eor #$40
    sta $0420,x
loc_E7F1:
    lda loc_E835+5,y
    sta $00
    lda $E831,y
    tay
    pla
loc_E7FB:
    cmp dat_E86C,y
    bcc loc_E805
    iny
    cpy $00
    bne loc_E7FB
loc_E805:
    lda $0640,x
    beq loc_E815
    pha
    lda $0440,x
    bpl loc_E84C
    pla
    cmp #$FF
    beq loc_E818
loc_E815:
    inc $0640,x
loc_E818:
    clc
    lda $0560,x
    adc dat_E87C,y
    sta $0560,x
    lda $0580,x
    adc dat_E88C,y
    sta $0580,x
    bpl loc_E835
    lda #$00
    sta $0560,x
    sta $0580,x
loc_E835:
    clc
    lda $05A0,x
    adc dat_E89C,y
    sta $05A0,x
    lda $05C0,x
    adc dat_E8AC,y
    sta $05C0,x
    jmp loc_E666
    .byte $60
loc_E84C:
    pla
    lsr $0420,x
    rts
    .byte $00,$FF,$FF,$0A,$FF,$05,$0A,$05,$00,$04,$FF,$FF,$0F,$FF,$09,$0F
    .byte $09,$04,$1B,$FF,$FF,$0F,$FF,$1B,$0F,$1B,$1B
dat_E86C:
    .byte $0D,$1B,$23,$25,$FF,$0D,$1B,$23,$25,$FF,$0F,$18,$22,$26,$2D,$FF
dat_E87C:
    .byte $0C,$B4,$CC,$00,$CD,$0C,$B4,$CC,$00,$CD,$C0,$40,$33,$CD,$CD,$80
dat_E88C:
    .byte $00,$FF,$01,$FC,$FF,$00,$FF,$01,$FC,$FF,$FF,$00,$00,$FF,$FF,$00
dat_E89C:
    .byte $E7,$80,$00,$00,$33,$19,$80,$00,$00,$CD,$19,$00,$5A,$CD,$34,$80
dat_E8AC:
    .byte $FF,$FF,$02,$00,$00,$00,$00,$FE,$00,$FF,$00,$00,$FF,$FE,$FF,$FF
    .byte $AD,$00,$04,$C9,$13,$D0,$59,$AD,$60,$04,$C9,$06,$B0,$52,$9D,$60
    .byte $04,$A8,$A9,$00,$9D,$80,$04
loc_E8D3:
    lda $0520
    sta $0520,x
    lda $0540
    sta $0540,x
    lda dat_E920,y
    php
    and #$7F
    sta $0B
    plp
    bpl loc_E8F1
    sec
    jsr sub_E0CD
    jmp loc_E8F5
loc_E8F1:
    clc
    jsr sub_E0AA
loc_E8F5:
    lda #$00
    sta $00
    lda $0420
    and #$40
    beq loc_E905
    tya
    clc
    adc #$07
    tay
loc_E905:
    lda dat_E927,y
    bpl loc_E90C
    dec $00
loc_E90C:
    clc
    adc $04C0
    sta $04C0,x
    lda $04E0
    adc $00
    sta $04E0,x
    rts
    .byte $5E,$20,$04,$60
dat_E920:
    .byte $09,$97,$9C,$9C,$8F,$02,$88
dat_E927:
    .byte $08,$09,$01,$01,$F0,$EC,$F4,$F8,$F7,$FF,$FF,$10,$14,$0C
loc_E935:
    lda $0460,x
    cmp #$03
    bcc loc_E987
    bne loc_E941
    inc $0460,x
loc_E941:
    lda $0460,x
    cmp #$09
    bcs loc_E987
    cmp #$08
    bne loc_E951
    lda #$04
    sta $0460,x
loc_E951:
    lda $0640,x
    cmp #$60
    bcc loc_E96C
    bne loc_E96F
    lda #$80
    sta $0420
    lda #$FF
    sta $05A0
    sta $05C0
    lda #$18
    jsr queue_sound
loc_E96C:
    inc $0640,x
loc_E96F:
    lda $0460
    cmp #$07
    beq loc_E982
    lda $0420
    bpl loc_E987
    lda $0400
    cmp #$0F
    beq loc_E987
loc_E982:
    lda #$09
    sta $0460,x
loc_E987:
    lda #$80
    sta $0420,x
    lda frame_counter
    and #$03
    bne loc_E997
    lda #$A0
    sta $0420,x
loc_E997:
    rts
loc_E998:
    ldy #$06
    jmp loc_E8D3
    .byte $60,$AD,$E8,$03,$9D,$C0,$04,$AD,$EE,$03,$9D,$E0,$04,$AD,$F4,$03
    .byte $9D,$20,$05,$AD,$FA,$03,$9D,$40,$05,$A0,$00,$B9,$E9,$03,$99,$E8
    .byte $03,$B9,$EF,$03,$99,$EE,$03,$B9,$F5,$03,$99,$F4,$03,$B9,$FB,$03
    .byte $99,$FA,$03,$C8,$C0,$06,$D0,$E3

; (not executed during recorded play)
sub_E9D5:
    lda $0520
    sta $03F9
    lda $0540
    sta $03FF
    lda $0420
    and #$40
    bne loc_E9FA
    sec
    lda $04C0
    sbc #$10
    sta $03ED
    lda $04E0
    sbc #$00
    sta $03F3
    rts
loc_E9FA:
    clc
    lda $04C0
    adc #$10
    sta $03ED
    lda $04E0
    adc #$00
    sta $03F3
    rts
loc_EA0C:
    jsr sub_EA8E
    bcs loc_EA12
    rts
loc_EA12:
    lda $B2
    cmp #$0A
    bcs loc_EA29
    inc $B2
    lda $B6
    ora #$08
    sta $B6
    lda $B2
    and #$01
    bne loc_EA29
    jmp loc_EAD0
loc_EA29:
    lda #$29
    jsr queue_sound
    rts
    .byte $20,$8E,$EA,$B0,$01,$60,$A9,$29,$20,$9C,$C1,$A5,$B3,$D0,$08,$A5
    .byte $B6,$09,$10,$85,$B6,$E6,$B3,$60,$20,$8E,$EA,$B0,$01,$60,$A9,$29
    .byte $20,$9C,$C1,$A5,$B4,$D0,$37,$A5,$B6,$09,$20,$85,$B6,$E6,$B4

; (not executed during recorded play)
sub_EA5E:
    jsr sub_E9D5
    ldy #$05
loc_EA63:
    lda $03E8,y
    sta $03E7,y
    lda $03EE,y
    sta $03ED,y
    lda $03F4,y
    sta $03F3,y
    lda $03FA,y
    sta $03F9,y
    dey
    bne loc_EA63
    lda #$80
    sta $0426
    lda #$2F
    sta $0406
    lda #$02
    sta $05E6
    rts

sub_EA8E:
    lda $0420,x
    and #$08
    beq loc_EA9F
    lda $0420,x
    and #$F7
    sta $0420,x
    clc
    rts
loc_EA9F:
    lda $0440,x
    bpl loc_EACB
    sec
    lda $0620,x
    sbc $0620
    bcs loc_EAB1
    eor #$FF
    adc #$01
loc_EAB1:
    cmp #$14
    bcs loc_EACE
    sec
    lda $0600,x
    sbc $0600
    bcs loc_EAC2
    eor #$FF
    adc #$01
loc_EAC2:
    cmp #$0C
    bcs loc_EACE
    lsr $0420,x
    sec
    rts
loc_EACB:
    lsr $0420,x
loc_EACE:
    clc
    rts
loc_EAD0:
    lda $4A
    sta $84
    lda #$3F
    sta $83
    ldy $84
    lda $0400
    sta $0400,y
    lda $0460
    sta $0460,y
    lda $0480
    sta $0480,y
    ldx #$00
    jsr sub_D65F
    lda #$34
    jsr queue_sound
    inc $2B
loc_EAF8:
    ldx $84
    lda $83
    sta $00
    and #$20
    beq loc_EB09
    sec
    lda #$20
    sbc $00
    sta $00
loc_EB09:
    lda $00
    and #$1F
    lsr a
    php
    lsr a
    sta $01
    plp
    bcc loc_EB25
    lda $04C0
    sbc $01
    sta $04C0,x
    lda $04E0
    sbc #$00
    jmp loc_EB32
loc_EB25:
    lda $04C0
    adc $01
    sta $04C0,x
    lda $04E0
    adc #$00
loc_EB32:
    sta $04E0,x
    jsr sub_CA02
    jsr b12_sub_9184
    lda #$00
    sta $5D
    sta $5E
    jsr sub_C172
    jsr b13_sub_BA5B
    jsr b12_sub_8239
    jsr sub_C085
    jsr sub_C067
    dec $83
    bne loc_EAF8
    dec $2B
    ldx $84
    stx $4A
    lda #$00
    sta $0420,x
    rts
loc_EB60:
    lda $0429
    and #$08
    beq loc_EB8D
    dec $05E9
    bne loc_EB8C
    lda #$40
    sta $05E9
    sta $B7
    lda #$01
    sta $B9
    lda #$00
    sta $B8
    sta $BA
    lda #$80
    sta $0429
    lda #$19
    jsr queue_sound
    lda #$32
    jsr queue_sound
loc_EB8C:
    rts
loc_EB8D:
    jsr sub_EA8E
    lda #$80
    sta $0429
    bcc loc_EBDC
    lda $0649
    bpl loc_EBA4
    lda $0460
    cmp #$04
    bcc loc_EC12
    rts
loc_EBA4:
    lda #$19
    jsr sub_DAB6
    lda #$18
    jsr queue_sound
    lda #$F0
    jsr queue_sound
    lda #$00
    sta $5B
    sta $0426
    lda $04C9
    sta $04C0
    lda $04E9
    sta $04E0
    lda $0529
    sta $0520
    lda $0549
    sta $0540
    lda #$FF
    sta $0649
    lda #$01
    sta $85
    rts
loc_EBDC:
    dec $05E9
    bne loc_EBF9
    lda #$40
    sta $05E9
    dec $0649
    bne loc_EBF9
    lda #$00
    sta $0649
    sta $7D
    lda #$04
    sta $B6
    ldx #$09
    rts
loc_EBF9:
    lda frame_counter
    and #$0F
    bne loc_EC12
    ldy #$00
    lda frame_counter
    and #$10
    bne loc_EC0A
    ldy $0649
loc_EC0A:
    sty $7D
    lda $B6
    ora #$04
    sta $B6
loc_EC12:
    lda $0469
    cmp #$09
    bcs loc_EC22
    cmp #$08
    bne loc_EC22
    lda #$04
    sta $0469
loc_EC22:
    rts
loc_EC23:
    lda #$00
    sta $044A
    lda $0429
    and #$A0
    sta $00
    lda frame_counter
    and #$08
    bne loc_EC3B
    lda $00
    ora #$20
    sta $00
loc_EC3B:
    lda $00
    sta $042A
    clc
    lda $18
    adc #$84
    sta $04CA
    lda $19
    adc #$00
    sta $04EA
    lda $1A
    sta $052A
    lda $1B
    sta $054A
    ldx #$0A
    clc
    lda #$60
    sta $0B
    jsr sub_E0AA
    rts
loc_EC64:
    jsr sub_EA8E
    bcs loc_EC88
    lda $0640,x
    bne loc_EC76
    lda $05C0,x
    bmi loc_EC77
    jsr sub_DEBA
loc_EC76:
    rts
loc_EC77:
    lda #$04
    sta $2F
    sta $30
    jsr sub_DF2A
    lda $06
    beq loc_EC76
    inc $0640,x
    rts
loc_EC88:
    lda #$29
    jsr queue_sound
    ldy #$01
    lda $0400,x
    cmp #$39
    beq loc_EC9C
    cmp #$3A
    bne loc_ECAF
    ldy #$04
loc_EC9C:
    tya
    clc
    adc $B1
    cmp #$0B
    bcc loc_ECA6
    lda #$0A
loc_ECA6:
    sta $B1
    lda $B6
    ora #$02
    sta $B6
    rts
loc_ECAF:
    lda $B6
    ora #$40
    sta $B6
    inc lives
    lda lives
    cmp #$0A
    bcc loc_ECC1
    lda #$09
    sta lives
loc_ECC1:
    rts
loc_ECC2:
    lda $0420,x
    pha
    jsr sub_EA8E
    pla
    sta $0420,x
    bcs loc_ECFF
    lda frame_counter
    and #$0F
    bne loc_ECEB
    jsr sub_E0F6
    tay
    and #$04
    asl a
    asl a
    asl a
    asl a
    ora #$80
    sta $0420,x
    lda dat_ED27,y
    tay
    jsr sub_D34C
loc_ECEB:
    lda $0400,x
    cmp #$3B
    bne loc_ECF8
    lda frame_counter
    and #$01
    bne loc_ECFE
loc_ECF8:
    jsr sub_F738
    jsr sub_DEBA
loc_ECFE:
    rts
loc_ECFF:
    lsr $0420,x
    lda #$31
    jsr queue_sound
    lda $B6
    ora #$04
    sta $B6
    clc
    lda $0640,x
    adc $7D
    sta $7D
    cmp #$0A
    bcs sub_ED1A
    rts

sub_ED1A:
    lda #$01
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr b01_sub_9198
    jmp select_game_banks
dat_ED27:
    .byte $16,$17,$18,$19,$1A,$19,$18,$17
dat_ED2F:
    .byte $A9,$1C,$1C,$A9,$1C,$A9,$A9,$1C,$1C,$1C,$BC,$35,$98,$9D,$9D,$9E
    .byte $0C,$2F,$47,$60,$60,$60,$23,$23,$23,$64,$64,$C2,$C2,$C2,$C2,$64
    .byte $E7,$E6,$E6,$E7,$E6,$E7,$E7,$E6,$E6,$E6,$E8,$E9,$E9,$E9,$E9,$E9
    .byte $EA,$EA,$EA,$EB,$EB,$EB,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC,$EC

sub_ED6F:
    lda $0780,y
    pha
    and #$F0
    sta $08
    pla
    and #$0F
    sta $09
    lda $07A0,y
    pha
    and #$F0
    sta $0A
    pla
    and #$0F
    sta $0B
    rts

sub_ED8A:
    lda $A7
    sta prg_bank_8000
    jsr apply_prg_banks
    jsr sub_DDA0
    ldx $68
    lda #$00
    sta $0C
    lda #$83
    sta $0D
loc_ED9E:
    lda ($0C),y
    sta $D9,x
    inx
    dec $0D
    bmi loc_ED9E
    stx $68
    lda #$00
    sta $00

sub_EDAD:
    lda $08
    and #$F0
    lsr a
    lsr a
    lsr a
    sta $0C
    lda #$08
    sta $0D
    lda $0A
    and #$F0
    asl a
    rol $0D
    asl a
    rol $0D
    ora $0C
    sta $0C
    lda $1C
    bne loc_EDD6
    lda $0B
    beq loc_EDD6
    lda $0D
    ora #$08
    sta $0D
loc_EDD6:
    txa
    pha
    ldx $68
    lda $0C
    sta $D9,x
    inc $68
    lda $0D
    ora $00
    sta $DA,x
    inc $68
    pla
    tax
    rts

sub_EDEB:
    sta $0460,x
    lda #$00
    sta $0480,x
    rts
loc_EDF4:
    lda $0640,x
    beq loc_EDFA
    rts
loc_EDFA:
    lda planet
    cmp #$03
    bcs loc_EE26
    ldy #$00
    lda stage_step
    cmp #$0D
    beq loc_EE0A
    ldy #$03
loc_EE0A:
    sty $03
    lda dat_EE1E,y
    beq loc_EE1A
    tay
    jsr sub_DE8E
    ldy $03
    iny
    bne loc_EE0A
loc_EE1A:
    inc $0640,x
    rts
dat_EE1E:
    .byte $52,$4A,$00,$A7,$00,$9D,$7B,$00
loc_EE26:
    bne loc_EE29
    rts
loc_EE29:
    ldy #$05
    bne loc_EE0A
    rts
loc_EE2E:
    inc $6A
    ldy stage_step
    lda dat_EED5,y
    bne loc_EE40
loc_EE37:
    jsr sub_ED1A
    ldx $4A
    lsr $0420,x
    rts
loc_EE40:
    cmp #$40
    bcc loc_EE4C
    tay
    jsr sub_DE8E
    lsr $0420,x
    rts
loc_EE4C:
    cmp #$04
    bcs loc_EE7C
    asl a
    asl a
    tax
    ldy #$01
loc_EE55:
    lda #$30
    sta $0407,y
    lda #$88
    sta $0427,y
    lda #$00
    sta $04E7,y
    sta $0547,y
    lda dat_EEF1,x
    sta $04C7,y
    inx
    lda dat_EEF1,x
    sta $0527,y
    inx
    dey
    bpl loc_EE55
    ldx $4A
    bne loc_EE37
loc_EE7C:
    bne loc_EEA4
    lda #$00
    sta $09
    sta $0B
    lda #$88
    sta $08
    lda #$B8
    sta $0A
    lda #$02
    sta $03
loc_EE90:
    ldy #$82
    jsr sub_DE62
    sec
    lda $0A
    sbc #$28
    sta $0A
    dec $03
    bpl loc_EE90
    lsr $0420,x
    rts
loc_EEA4:
    lda #$10
    sta $04C0,x
    lda #$80
    sta $0520,x
    ldy #$8C
    jsr sub_DE8E
    lda #$70
    sta $04C0,x
    lda #$38
    sta $0520,x
    ldy #$8E
    jsr sub_DE8E
    jsr sub_ED1A
    lda #$20
    sta $0529
    lda #$B0
    sta $04C9
    ldx $4A
    lsr $0420,x
    rts
dat_EED5:
    .byte $FF,$FF,$00,$FF,$C4,$FF,$FF,$01,$FF,$00,$FF,$7A,$FF,$FF,$02,$FF
    .byte $05,$FF,$67,$FF,$FF,$FF,$04,$FF,$72,$FF,$FF,$FF
dat_EEF1:
    .byte $7B,$FF,$03,$FF,$60,$50,$98,$78,$38,$50,$B0,$60,$38,$58,$90,$48
    .byte $DE,$16,$01,$D0,$03,$4C,$83,$AD,$4C,$14,$AD

sub_EF0C:
    lda #$00
    sta $0156,x
    lda $0440,x
    bpl loc_EF50
    lda $0620,x
    cmp #$30
    bcc loc_EF50
    sec
    lda $0520
    sbc $0520,x
    lda $0540
    sbc $0540,x
    bcs loc_EF50
    cmp #$FF
    bne loc_EF50
    jsr sub_E1F6
    ldy $0B
    bne loc_EF50
    ldy $0A
    cpy $00
    bcs loc_EF50
    lda $01
    sta $0156,x
    lda $08
    sta $0166,x
    ldy #$01
    lda $05C0,x
    bmi loc_EF51
    sty $5D
loc_EF50:
    rts
loc_EF51:
    sty $5E
    rts
loc_EF54:
    lda #$00
    sta $00
    lda #$21
    sta $01
    jsr sub_EFA1
    lda #$21
    jsr sub_F044
    jmp loc_EF8A
    .byte $A9,$04,$85,$00,$A9,$21,$85,$01,$20,$A1,$EF,$A9,$21,$20,$52,$F0
    .byte $4C,$8A,$EF
loc_EF7A:
    lda #$04
    sta $00
    lda #$32
    sta $01
    jsr sub_EFA1
    lda #$32
    jsr sub_F052
loc_EF8A:
    lda #$13
    sta $00
    lda #$01
    sta $01
    jsr sub_EF0C
    jsr sub_DEF1
    lda $05E0,x
    bpl loc_EFA0
    jmp $AD83                   ; target in a switchable bank
loc_EFA0:
    rts

sub_EFA1:
    lda $0420,x
    and #$08
    beq loc_EFB7
    lda #$83
    sta $0420,x
    lda $00
    sta $0640,x
    lda $01
    sta $0106,x
loc_EFB7:
    rts

sub_EFB8:
    lda $04C0
    sta $0A
    lda $04E0
    sta $0B
    lda $B0
    and #$07
    tay
    lda dat_F005,y
    pha
    lda $B0
    and #$03
    tay
    pla
    eor $0420
    and #$40
    beq loc_EFE6
loc_EFD8:
    sec
    lda $0A
    sbc dat_F001,y
    pha
    lda $0B
    sbc #$00
    bcs loc_EFFB
    pla
loc_EFE6:
    clc
    lda $0A
    adc dat_F001,y
    pha
    lda $0B
    adc #$00
    cmp $42
    bcc loc_EFFB
    beq loc_EFFB
    pla
    jmp loc_EFD8
loc_EFFB:
    sta $0B
    pla
    sta $0A
    rts
dat_F001:
    .byte $18,$30,$40,$30
dat_F005:
    .byte $00,$00,$00,$00,$00,$40,$40,$40
loc_F00D:
    lda $0460,x
    cmp #$04
    bcc loc_F019
    lda #$00
    sta $0480,x
loc_F019:
    lda $0520,x
    cmp #$A0
    bcc loc_F030
    lsr $0420,x
    rts
    .byte $BD,$C0,$05,$C9,$FE,$D0,$05,$A9,$80,$9D,$A0,$05
loc_F030:
    jsr sub_E2CA
    bcs loc_F040
    lda $0420,x
    and #$F7
    sta $0420,x
    jmp sub_DEF1
loc_F040:
    lsr $0420,x
    rts

sub_F044:
    sta $00
    dec $0106,x
    bne loc_F068
    ldy $0640,x
    iny
    jmp loc_F05D

sub_F052:
    sta $00
    dec $0106,x
    bne loc_F068
    ldy $0640,x
    dey
loc_F05D:
    tya
    and #$07
    sta $0640,x
    lda $00
    sta $0106,x
loc_F068:
    lda $0640,x
    tay
    and #$04
    asl a
    asl a
    asl a
    asl a
    ora #$83
    sta $0420,x
    lda dat_F07F,y
    tay
    jsr sub_D34C
    rts
dat_F07F:
    .byte $16,$17,$18,$19,$1A,$19,$18,$17,$BD,$20,$04,$29,$08,$F0,$0B,$A9
    .byte $A0,$9D,$20,$04,$A9,$A0,$9D,$06,$01,$60,$A5,$4D,$C9,$0A,$B0,$29
    .byte $DE,$06,$01,$D0,$23,$A9,$A0,$9D,$06,$01,$A9,$28,$85,$0A,$A9,$02
    .byte $85,$0B,$A9,$A0,$85,$08,$A9,$01,$85,$09,$A0,$7E,$20,$62,$DE,$B0
    .byte $07,$A4,$00,$A9,$90,$99,$16,$01,$60,$A0,$00,$20,$D6,$F0,$A0,$03
    .byte $20,$D6,$F0,$5E,$20,$04,$60,$A9,$00,$85,$09,$A9,$30,$85,$08,$B9
    .byte $F0,$F0,$85,$0B,$B9,$F1,$F0,$85,$0A,$B9,$F2,$F0,$A8,$20,$62,$DE
    .byte $60,$02,$60,$72,$01,$F0,$76
loc_F0F6:
    lda $05E0,x
    bpl loc_F108
    lda #$01
loc_F0FD:
    pha
    jsr sub_E0E3
    ldx $4A
    pla
    jsr sub_E36F
    rts
loc_F108:
    lda $0420,x
    and #$08
    beq loc_F167
    inc $0106,x
    lda $0106,x
    cmp #$40
    bne loc_F139
    lda $0420,x
    and #$D0
    ora #$13
    sta $0420,x
    lda $0440,x
    and #$CF
    sta $0440,x
    lda #$B4
    sta $0106,x
    jsr sub_F2BD
    lda #$01
    inc $0460,x
    rts
loc_F139:
    ldy #$60
    lda $0106,x
    pha
    and #$04
    bne loc_F145
    ldy #$70
loc_F145:
    sty $00
    lda $0440,x
    and #$EF
    ora $00
    sta $0440,x
    ldy #$00
    pla
    and #$01
    bne loc_F15A
    ldy #$20
loc_F15A:
    sty $00
    lda $0420,x
    and #$C8
    ora $00
    sta $0420,x
    rts
loc_F167:
    lda #$07
    sta $2F
    lda #$13
    sta $30
    lda $0106,x
    beq loc_F177
    dec $0106,x
loc_F177:
    lda $0640,x
    bne loc_F1B2
    ldy #$04
    jsr sub_D34C
    lda $0460,x
    cmp #$04
    bcc loc_F18D
    lda #$01
    sta $0460,x
loc_F18D:
    jsr sub_DF1E
    lda $05
    bne loc_F19B
    lda $06
    beq loc_F19B
    jmp loc_F262
loc_F19B:
    lda #$01
    sta $0640,x
    ldy #$00
loc_F1A2:
    lda dat_F2B6,y
    tay
    jsr sub_D34C
    lda #$06
    jsr sub_EDEB
    jsr sub_E27B
    rts
loc_F1B2:
    cmp #$02
    bcs loc_F1DD
    lda $05C0,x
    php
    jsr sub_DF1E
    plp
    bpl loc_F1D2
    lda $06
    beq loc_F1D2
    lda #$00
    sta $0580,x
    sta $0560,x
    jsr sub_EDEB
    jmp loc_F262
loc_F1D2:
    lda #$00
    sta $0480,x
    lda #$0A
    sta $0116,x
    rts
loc_F1DD:
    bne loc_F1F7
    inc $0126,x
    lda $0126,x
    cmp #$10
    bcc loc_F1EE
    lda #$01
    sta $0640,x
loc_F1EE:
    jsr sub_DEF1
    lda #$00
    sta $0480,x
    rts
loc_F1F7:
    lda $0460,x
    cmp #$09
    bne loc_F234
    lda $0480,x
    bne loc_F234
    lda #$7A
    sta $0116,x
    lda $0420,x
    and #$40
    sta $02
    ldy #$95
    jsr sub_DE8E
    bcs loc_F234
    ldx $00
    lda $0420,x
    ora $02
    sta $0420,x
    lda #$96
    sta $0116,x
    lda #$0F
    sta $0B
    clc
    jsr sub_E0AA
    ldy #$05
    jsr sub_D34C
    ldx $4A
loc_F234:
    lda $0460,x
    beq loc_F23D
    jsr sub_DEF7
    rts
loc_F23D:
    sta $0480,x
    lda #$B4
    sta $0106,x
    lda $0116,x
    cmp #$01
    bne loc_F25F
    ldy #$00
    jsr sub_D34C
    lda #$FF
    sta $05C0,x
    sta $05A0,x
    jsr sub_DF1E
    jmp loc_F262
loc_F25F:
    jsr sub_DEF7
loc_F262:
    lda $0106,x
    bne loc_F273
    ldy #$00
    jsr sub_D34C
    jsr sub_E27B
    lda #$03
    bne loc_F278
loc_F273:
    jsr sub_F2BD
    bcc loc_F2B5
loc_F278:
    sta $0640,x
    tay
    lda dat_F2B9,y
    jsr sub_EDEB
    lda #$00
    sta $0126,x
    cpy #$01
    bcc loc_F2AD
    bne loc_F295
    lda $B0
    and #$01
    tay
    jmp loc_F1A2
loc_F295:
    cpy #$02
    bne loc_F2B5
    ldy $06
    lda $8977,y
    and #$01
    bne loc_F2AD
    lda $06
    cmp #$03
    beq loc_F2AD
    ldy #$02
    jmp loc_F1A2
loc_F2AD:
    lda #$00
    sta $0640,x
    jsr sub_E27B
loc_F2B5:
    rts
dat_F2B6:
    .byte $02,$03,$00
dat_F2B9:
    .byte $01,$06,$06,$07

sub_F2BD:
    lda $0116,x
    beq loc_F2C7
    dec $0116,x
    bne loc_F2DB
loc_F2C7:
    lda #$3C
    sta $0116,x
    jsr sub_E0F6
    tay
    lda dat_F2DD,y
    bpl loc_F2D9
    lda $B0
    and #$01
loc_F2D9:
    sec
    rts
loc_F2DB:
    clc
    rts
dat_F2DD:
    .byte $00,$80,$00,$02,$00,$02,$00,$80,$60
loc_F2E6:
    dec $0116,x
    bne loc_F2EF
    lsr $0420,x
    rts
loc_F2EF:
    ldy #$00
    jsr sub_D34C
    lda #$99
    sta $0560,x
    lda #$01
    sta $0580,x
    ldy #$07
    lda $04C0,x
    and #$F0
    sta $08
    lda $04E0,x
    sta $09
    lda $0520,x
    and #$F0
    sta $0A
    lda $0540,x
    sta $0B
loc_F318:
    lda $09
    cmp dat_F3A7,y
    bne loc_F348
    lda $08
    cmp dat_F39F,y
    bne loc_F348
    cpy #$03
    bne loc_F32E
    lda $0A
    beq loc_F341
loc_F32E:
    lda $0B
    cmp dat_F3B7,y
    bne loc_F348
    sec
    lda $0A
    sbc dat_F3AF,y
    bcc loc_F348
    cmp #$30
    bcs loc_F348
loc_F341:
    jsr sub_F34F
    lsr $0420,x
    rts
loc_F348:
    dey
    bpl loc_F318
    jsr sub_DEF1
    rts

sub_F34F:
    lda dat_F39F,y
    ora #$08
    sta $0A
    lda $04E0,x
    sta $0B
    lda dat_F3AF,y
    sta $08
    lda dat_F3B7,y
    sta $09
    ldy #$02
loc_F367:
    sty $02
    lda dat_F393,y
    tay
    jsr sub_DE62
    bcs loc_F390
    ldx $00
    ldy $02
    lda dat_F396,y
    sta $0580,x
    lda dat_F399,y
    sta $05C0,x
    lda dat_F39C,y
    sta $0420,x
    lda #$3C
    sta $0640,x
    dey
    bpl loc_F367
loc_F390:
    ldx $4A
    rts
dat_F393:
    .byte $96,$97,$97
dat_F396:
    .byte $00,$20,$20
dat_F399:
    .byte $18,$00,$00
dat_F39C:
    .byte $88,$88,$C8
dat_F39F:
    .byte $90,$B0,$C0,$F0,$00,$20,$50,$70
dat_F3A7:
    .byte $00,$00,$00,$00,$01,$01,$01,$01
dat_F3AF:
    .byte $00,$80,$80,$D0,$40,$60,$10,$A0
dat_F3B7:
    .byte $01,$01,$00,$00,$01,$00,$01,$00
loc_F3BF:
    lda $0420,x
    and #$08
    beq loc_F3D1
    jsr sub_DFEE
    jsr sub_E02F
    lda #$81
    sta $0420,x
loc_F3D1:
    dec $0640,x
    bne loc_F3DA
    lsr $0420,x
    rts
loc_F3DA:
    jsr sub_DEF7
    rts

sub_F3DE:
    jsr sub_DE8E
    ldy $00
    txa
    sta $0640,y
    rts
loc_F3E8:
    lda $0420,x
    and #$08
    beq loc_F409
    lda #$A0
    sta $0420,x
    lda #$20
    sta $0440,x
    lda #$F0
    sta $0106,x
    ldy #$99
    jsr sub_F3DE
    ldy #$9B
    jsr sub_F3DE
    rts
loc_F409:
    lda $0106,x
    bne loc_F463
    dec $0116,x
    php
    ldy $0640,x
    bne loc_F44A
    lda $0116,x
    cmp #$1E
    bcc loc_F425
    bne loc_F433
    lda #$01
    sta $0460,x
loc_F425:
    cmp #$0F
    bne loc_F42E
    lda #$00
    sta $0460,x
loc_F42E:
    lda #$97
    sta $0420,x
loc_F433:
    plp
    bne loc_F45F
    inc $0640,x
    ldy #$08
    jsr sub_D34C
    lda #$2C
    sta $0116,x
    lda #$87
    sta $0420,x
    bne loc_F45F
loc_F44A:
    plp
    bne loc_F45F
    lda $0126,x
    and #$03
    tay
    lda dat_F520,y
    sta $0106,x
    lda #$A0
    sta $0420,x
    rts
loc_F45F:
    jsr sub_DEEB
loc_F462:
    rts
loc_F463:
    dec $0106,x
    bne loc_F462
    clc
    lda $1A
    adc #$A8
    sta $0520,x
    lda $1B
    adc #$00
    sta $0540,x
    ldy $0126,x
    lda dat_F511,y
    sta $04C0,x
    sta $00
    lda $0136,x
    bne loc_F4CD
    lda dat_F524,y
    tay
    ldx $68
loc_F48D:
    lda dat_C360,y
    sta $D9,x
    inx
    iny
    tya
    and #$0F
    bne loc_F48D
    stx $68
    lda $00
    pha
    sec
    lda $00
    sbc #$10
    sta $08
    lda #$00
    sta $09
    lda #$A0
    sta $0A
    lda #$01
    sta $0B
    lda #$80
    sta $00
    jsr sub_EDAD
    pla
    lsr a
    lsr a
    lsr a
    tax
    lda dat_F533,x
    ora $6E
    sta $6E
    lda dat_F534,x
    ora $6F
    sta $6F
    ldx $4A
loc_F4CD:
    ldy $0126,x
    iny
    cpy #$0F
    bne loc_F4DC
    lda #$01
    sta $0136,x
    ldy #$00
loc_F4DC:
    tya
    sta $0126,x
    lda #$87
    sta $0420,x
    ldy #$07
    jsr sub_D34C
    lda #$4A
    sta $0116,x
    lda #$00
    sta $0640,x
    lda #$9A
    sta $02
    lda #$03
    sta $01
    lda #$00
    sta $03
    jsr b13_sub_AD9C
    clc
    lda #$30
    sta $0B
    jsr sub_E0AA
    lda #$23
    jsr queue_sound
    rts
dat_F511:
    .byte $50,$90,$E0,$30,$C0,$80,$10,$60,$F0,$70,$B0,$20,$A0,$40,$D0
dat_F520:
    .byte $F0,$96,$32,$96
dat_F524:
    .byte $00,$00,$00,$00,$00,$10,$00,$20,$20,$30,$30,$30,$30,$30,$30
dat_F533:
    .byte $80
dat_F534:
    .byte $00,$40,$00,$20,$00,$10,$00,$08,$00,$04,$00,$02,$00,$01,$00,$00
    .byte $80,$00,$40,$00,$20,$00,$10,$00,$08,$00,$04,$00,$02,$00,$01
loc_F553:
    lda #$38
    sta $08
    lda #$00
    sta $09
    jsr sub_F569
    bcc loc_F568
    jsr sub_DEF7
    lda #$87
    sta $0420,x
loc_F568:
    rts

sub_F569:
    ldy $0640,x
    lda $0420,y
    and #$20
    beq loc_F57A
    lda #$A0
    sta $0420,x
    clc
    rts
loc_F57A:
    clc
    lda $0520,y
    adc $08
    sta $0520,x
    lda $0540,y
    adc $09
    sta $0540,x
    lda $04C0,y
    sta $04C0,x
    sec
    rts
loc_F593:
    lda #$E4
    sta $08
    lda #$FF
    sta $09
    jsr sub_F569
    bcs loc_F5A1
    rts
loc_F5A1:
    lda $0640,y
    bne loc_F5AD
    lda $0116,y
    cmp #$10
    bcs loc_F5B3
loc_F5AD:
    lda #$A0
    sta $0420,x
    rts
loc_F5B3:
    jsr sub_DEF7
    lda #$A7
    sta $0420,x
    lda $00
    and #$01
    bne loc_F5C2
    rts
loc_F5C2:
    ldy $0640,x
    lda #$01
    sta $0460,y
    lsr $0420,x
    lda $0640,x
    pha
loc_F5D1:
    jsr sub_CA02
    jsr sub_F606
    pla
    pha
    tay
    lda $04C0,y
    sta $04C0
    lda $0520,y
    sbc #$20
    sta $0520
    lda $0620
    cmp #$A8
    bcs loc_F5FC
    jsr sub_F613
    lda $2B
    bpl loc_F5D1
    pla
    ldx #$10
    stx $4A
    rts
loc_F5FC:
    pla
    lda #$80
    sta $70
    ldx #$10
    stx $4A
    rts

; (not executed during recorded play)
sub_F606:
    lda #$00
    sta $5D
    sta $5E
    jsr sub_C172
    jsr b13_sub_BA5B
    rts

; (not executed during recorded play)
sub_F613:
    jsr sub_E3FC
    jsr sub_E5F1
    jsr sub_C085
    jsr sub_C0A6
    jsr sub_C067
    rts
loc_F623:
    lda area
    cmp #$0A
    bne sub_F655
    ldy $0640,x
    cpy #$06
    beq loc_F654
    sec
    lda $1A
    sbc dat_F697,y
    lda $1B
    sbc dat_F69D,y
    bcc loc_F654
    lda $1A
    sta $0520,x
    lda $1B
    sta $0540,x
    inc $0540,x
    jsr sub_F655
    bcs loc_F654
    ldx $4A
    inc $0640,x
loc_F654:
    rts

sub_F655:
    lda #$00
    sta $04

sub_F659:
    ldy #$05
loc_F65B:
    lda $0430,y
    bpl loc_F662
    sec
    rts
loc_F662:
    dey
    bpl loc_F65B
    lda #$01
    sta $02
    ldx #$05
loc_F66B:
    stx $03
    ldy dat_F691,x
    jsr sub_DEAA
    ldx $03
    lda $02
    sta $0136,x
    clc
    adc #$09
    sta $02
    lda #$0A
    sta $0126,x
    lda $04
    sta $0650,x
    sta $0116,x
    dex
    bpl loc_F66B
    clc
    rts
dat_F691:
    .byte $A0,$9F,$9F,$9F,$9F,$9E
dat_F697:
    .byte $A0,$D0,$80,$50,$50,$60
dat_F69D:
    .byte $00,$01,$03,$04,$06,$06
loc_F6A3:
    jsr sub_DEF7
    lda $00
    pha
    jsr sub_F6F7
    jsr sub_DEBA
    pla
    and #$02
    bne sub_F6B5
    rts

sub_F6B5:
    ldy #$10
loc_F6B7:
    lda $0420,y
    bpl loc_F6E2
    lda $0400,y
    cmp #$9F
    beq loc_F6C7
    cmp #$A0
    bne loc_F6E2
loc_F6C7:
    lda #$A1
    sta $0400,y
    lda #$00
    sta $0480,y
    sta $0460,y
loc_F6D4:
    lda $0440,y
    ora #$10
    sta $0440,y
    iny
    cpy #$16
    bne loc_F6D4
    rts
loc_F6E2:
    iny
    tya
    cpy #$15
    bne loc_F6B7
    .byte $20,$E3,$E0,$A0,$15,$D0,$D8
dat_F6EF:
    .byte $09,$0A,$0B,$0C,$0D,$0C,$0B,$0A

sub_F6F7:
    dec $0116,x
    bne loc_F707
    jsr sub_E0F6
    sta $0106,x
    lda #$1E
    sta $0116,x
loc_F707:
    dec $0126,x
    bne sub_F738
    lda #$12
    sta $0126,x
    sec
    lda $0640,x
    tay
    sbc $0106,x
    beq loc_F72D
    and #$04
    beq loc_F728
    iny
    cpy #$08
    bne loc_F72D
    ldy #$00
    beq loc_F72D
loc_F728:
    dey
    bpl loc_F72D
    ldy #$07
loc_F72D:
    jsr sub_F76D
    lda $0440,x
    and #$DF
    sta $0440,x

sub_F738:
    lda $04E0,x
    bne loc_F753
    lda $0420,x
    and #$40
    beq loc_F753
    lda $04C0,x
    cmp #$10
    bcs loc_F753
    lda #$00
    sta $0560,x
    sta $0580,x
loc_F753:
    lda $05C0,x
    bmi loc_F76C
    lda $0540,x
    bne loc_F76C
    lda $0520,x
    cmp #$10
    bcs loc_F76C
    lda #$00
    sta $05C0,x
    sta $05A0,x
loc_F76C:
    rts

sub_F76D:
    tya
    sta $0640,x
    and #$04
    asl a
    asl a
    asl a
    asl a
    pha
    ora #$83
    sta $0420,x
    pla
    ora #$A0
    sta $0440,x
    lda dat_F6EF,y
    tay
    jsr sub_D34C
    rts
loc_F78B:
    jsr sub_F738
    jsr sub_DEF1
    lda $00
    and #$02
    beq loc_F7A2
    jsr sub_F6B5
    ldx $4A
    lda $0420,x
    bmi loc_F7A2
    rts
loc_F7A2:
    dec $0126,x
    bne loc_F7BE
    lda #$09
    sta $0126,x
    ldy $0106,x
    lda $0641,x
    sta $0106,x
    lda dat_F7BF,y
    sta $0460,x
    jsr sub_F76D
loc_F7BE:
    rts
dat_F7BF:
    .byte $00,$01,$02,$03,$04,$03,$02,$01
loc_F7C7:
    lda #$80
    sta $0440,x
    rts
loc_F7CD:
    sec
    lda #$C2
    sbc $38
    sta $0520,x
    lda #$01
    sbc #$00
    sta $0540,x
    lda $05E0,x
    beq loc_F823
    jsr sub_DEF7
    lda $05E0,x
    cmp #$0A
    bcs loc_F834
    lda #$00
    sta $02
    lda #$44
    sta $04
    ldx #$04
loc_F7F5:
    stx $03
    ldy dat_F881,x
    jsr sub_DEAA
    ldx $03
    lda $02
    sta $0116,x
    clc
    adc #$0F
    sta $02
    lda $04
    sta $0126,x
    sec
    sbc #$0F
    sta $04
    dex
    bpl loc_F7F5
    ldx $4A
    lda #$00
    sta $05E0,x
    lda #$A0
    sta $0420,x
    rts
loc_F823:
    lda $0434
    bpl loc_F82F
    lda $0414
    cmp #$A3
    beq loc_F834
loc_F82F:
    lda #$02
    jmp loc_F0FD
loc_F834:
    inc $0640,x
    lda $0640,x
    cmp #$40
    bne loc_F880
    lda #$00
    sta $0640,x
    ldy $0106,x
    sty $02
    inc $0106,x
    cpy #$04
    bne loc_F854
    lda #$00
    sta $0106,x
loc_F854:
    lda dat_F886,y
    sta $0A
    lda dat_F88B,y
    sta $0B
    lda #$00
    sta $09
    sta $08
    ldy #$A5
    jsr sub_DE62
    bcs loc_F880
    ldx $00
    ldy $02
    lda dat_F890,y
    sta $0116,x
    lda #$40
    sta $0106,x
    tya
    sta $0126,x
    ldx $4A
loc_F880:
    rts
dat_F881:
    .byte $A4,$A4,$A4,$A4,$A3
dat_F886:
    .byte $B8,$18,$D8,$68,$48
dat_F88B:
    .byte $00,$01,$00,$01,$01
dat_F890:
    .byte $B0,$CC,$B0,$B0,$B0,$BD,$40,$06,$C9,$01,$B0,$03,$4C,$47,$F9,$F0
    .byte $03,$4C,$3C,$F9,$DE,$36,$01,$D0,$22,$20,$F6,$E0,$85,$00,$BD,$40
    .byte $04,$10,$0E,$BD,$20,$06,$C9,$30,$90,$07,$38,$A9,$04,$E5,$00,$85
    .byte $00

sub_F8C1:
    lda $00
    sta $0116,x
    lda #$21
    sta $0136,x

sub_F8CB:
    dec $0126,x
    bne loc_F8F5
    lda #$08
    sta $0126,x
    sec
    lda $0106,x
    tay
    sbc $0116,x
    beq loc_F8F1
    and #$04
    beq loc_F8EC
    iny
    cpy #$08
    bne loc_F8F1
    ldy #$00
    beq loc_F8F1
loc_F8EC:
    dey
    bpl loc_F8F1
    ldy #$07
loc_F8F1:
    tya
    sta $0106,x
loc_F8F5:
    jsr sub_DEF7
    lda $05E0,x
    bpl loc_F93B
    inc $0640,x
    ldy #$04
    lda #$21
    sta $00
loc_F906:
    lda #$02
    sta $0650,y
    lda $00
    sta $0116,y
    sec
    sbc #$08
    sta $00
    dey
    bpl loc_F906
    inc $6A
    ldx #$0F
loc_F91C:
    lda $0410,x
    cmp #$7A
    bne loc_F929
    lsr $0430,x
    jmp loc_F936
loc_F929:
    cmp #$B0
    bcc loc_F936
    cmp #$B5
    bcs loc_F936
    lda #$FF
    sta $05F0,x
loc_F936:
    dex
    bpl loc_F91C
    ldx $4A
loc_F93B:
    rts
    .byte $DE,$06,$01,$D0,$05,$A9,$00,$4C,$FD,$F0,$60,$BD,$06,$01,$F0,$05
    .byte $DE,$06,$01,$D0,$26,$BD,$16,$01,$D0,$19,$FE,$40,$06,$A9,$04,$9D
    .byte $06,$01,$9D,$16,$01,$A9,$10,$9D,$26,$01,$A9,$40,$9D,$36,$01,$A0
    .byte $00,$F0,$05,$DE,$16,$01,$A0,$10,$20,$4C,$D3,$20,$EB,$DE,$60,$BD
    .byte $40,$06,$C9,$01,$B0,$03,$4C,$47,$F9,$D0,$7C
loc_F987:
    dec $0126,x
    bne loc_F99D
    lda #$08
    sta $0126,x
    lda $0116,x
    sta $0106,x
    lda $0107,x
    sta $0116,x
loc_F99D:
    txa
    and #$07
    beq loc_F9A6
    jsr sub_DEF7
    rts
loc_F9A6:
    jsr sub_DEEB
loc_F9A9:
    ldy $0106,x
    lda $0520,x
    sta $0521,x
    lda $0540,x
    sta $0541,x
    lda $0400,x
    cmp #$D0
    beq loc_F9CC
    lda dat_FA18,y
    sta $0B
    lda dat_FA30,y
    sta $08
    jmp loc_F9D6
loc_F9CC:
    lda dat_FA20,y
    sta $0B
    lda dat_FA38,y
    sta $08
loc_F9D6:
    inx
    lda dat_FA28,y
    bne loc_F9E3
    clc
    jsr sub_E0AA
    jmp loc_F9E7
loc_F9E3:
    sec
    jsr sub_E0CD
loc_F9E7:
    dex
    clc
    lda $04C0,x
    adc $08
    sta $04C1,x
    lda $04E0,x
    adc dat_FA40,y
    sta $04E1,x
    inx
    txa
    and #$03
    bne loc_F9A9
    ldx $4A
    rts
    .byte $DE,$06,$01,$D0,$0F,$A9,$A6,$85,$02,$A9,$03,$85,$01,$A9,$00,$85
    .byte $03,$20,$94,$AD,$60
dat_FA18:
    .byte $0C,$08,$00,$0A,$0C,$0A,$00,$08
dat_FA20:
    .byte $08,$05,$00,$05,$08,$05,$00,$05
dat_FA28:
    .byte $FF,$FF,$00,$00,$00,$00,$00,$FF
dat_FA30:
    .byte $00,$0A,$0E,$08,$00,$F8,$F2,$F6
dat_FA38:
    .byte $00,$05,$08,$05,$00,$FB,$F8,$FB
dat_FA40:
    .byte $00,$00,$00,$00,$00,$FF,$FF,$FF
loc_FA48:
    lda $0106,x
    beq loc_FA78
    dec $0106,x
    cmp #$20
    bcs loc_FA5B
    lda #$03
    jsr sub_EDEB
    beq loc_FA67
loc_FA5B:
    lda $0460,x
    cmp #$02
    bne loc_FA67
    lda #$00
    sta $0460,x
loc_FA67:
    sec
    lda $0116,x
    sbc $38
    sta $0520,x
    lda #$01
    sbc #$00
    sta $0540,x
    rts
loc_FA78:
    lda #$91
    sta $0420,x
    lda #$04
    jsr sub_EDEB
    lda #$04
    sta $2F
    sta $30
    jsr sub_DEF1
    ldy $0540,x
    beq loc_FA9F
    lda $0520,x
    cmp #$A0
    bcc loc_FA9F
    lsr $0420,x
    lda $0440,x
    bmi loc_FAA0
loc_FA9F:
    rts
loc_FAA0:
    ldy $0126,x
    lda dat_FAF5,y
    tay
    ldx #$05
loc_FAA9:
    lda $07C0,y
    bmi loc_FAB2
    iny
    dex
    bne loc_FAA9
loc_FAB2:
    dey
    cpx #$05
    beq loc_FAC4
    stx $01
    txa
    asl a
    tax
    beq loc_FAC1
    jsr sub_FAC5
loc_FAC1:
    jsr sub_FAC5
loc_FAC4:
    rts

sub_FAC5:
    jsr sub_ED6F
    tya
    pha
    lda dat_FAFA,x
    sta $07C0,y
    and #$03
    asl a
    asl a
    tay
    txa
    pha
    ldx $68
loc_FAD9:
    lda dat_FB04,y
    sta $D9,x
    inx
    iny
    tya
    and #$03
    bne loc_FAD9
    stx $68
    lda #$00
    sta $00
    jsr sub_EDAD
    pla
    tax
    pla
    tay
    inx
    iny
    rts
dat_FAF5:
    .byte $00,$0A,$05,$14,$0F
dat_FAFA:
    .byte $84,$00,$85,$87,$85,$86,$85,$86,$85,$86
dat_FB04:
    .byte $FF,$FE,$EF,$EE,$9F,$9E,$8F,$8E,$BF,$BE,$AF,$AE,$DF,$DE,$CF,$CE
loc_FB14:
    lda $05E0,x
    bpl loc_FB2D
    lda $0640,x
    cmp #$02
    bcc loc_FB28
    ldy $0126,x
    lda #$00
    sta $0420,y
loc_FB28:
    lda #$00
    jmp loc_F0FD
loc_FB2D:
    lda $0420,x
    and #$08
    beq loc_FB4F
    clc
    lda $18
    adc #$FF
    sta $04C0,x
    lda $19
    adc #$00
    sta $04E0,x
loc_FB43:
    lda #$9A
    sta $0520,x
    lda #$83
    sta $0420,x
    bne loc_FB95
loc_FB4F:
    lda $0640,x
    cmp #$01
    bcs loc_FB8E
    lda $0106,x
    bpl loc_FB73
    jsr sub_E1F6
    lda $0B
    bne loc_FB85
    lda $0A
    cmp #$08
    bcs loc_FB85
    lda $B0
    and #$01
    tay
    lda dat_FCBE,y
    sta $0106,x
loc_FB73:
    dec $0106,x
    bne loc_FB85
    inc $0640,x
    lda #$28
    sta $0106,x
    ldy #$00
    jsr sub_D34C
loc_FB85:
    lda #$00
    jsr sub_EDEB
    jsr sub_DEF1
    rts
loc_FB8E:
    bne loc_FBDF
    dec $0106,x
    bne loc_FB85
loc_FB95:
    jsr sub_E27B
    lda $0116,x
    cmp #$02
    bcs loc_FBB2
loc_FB9F:
    lda #$FF
    sta $0106,x
    ldy #$1B
    jsr sub_D34C
    lda #$00
    sta $0640,x
    inc $0116,x
    rts
loc_FBB2:
    ldy #$A8
    jsr sub_DE8E
    bcs loc_FB9F
    lda $00
    sta $0126,x
    tay
    lda $0420,x
    and #$FD
    sta $0420,y
    and #$40
    sta $0440,y
    inc $0640,x
    lda #$01
    jsr sub_EDEB
    lda #$00
    sta $0116,x
    lda #$54
    sta $0106,x
    rts
loc_FBDF:
    lda $0640,x
    cmp #$03
    bcs loc_FC54
    dec $0106,x
    bne loc_FC07
loc_FBEB:
    lda #$04
    sta $0640,x
    ldy $0126,x
    lda #$0B
    sta $0460,y
    lda #$20
    sta $0106,x
    lda #$00
    sta $0480,x
    sta $0480,y
    bne loc_FC50
loc_FC07:
    lda $0460,x
    cmp #$04
    bcc loc_FC44
    lda #$70
    sta $0F
    lda #$30
    sta $0E
    jsr sub_E324
    bcc loc_FC44
    ldy #$09
loc_FC1D:
    lda $0430,y
    bmi loc_FC44
    dey
    bpl loc_FC1D
    inc $0640,x
    lda #$20
    sta $0106,x
    lda #$08
    sta $0460,x
    ldy $0126,x
    lda #$07
    sta $0460,y
    lda #$00
    sta $0480,x
    sta $0480,y
    beq loc_FC50
loc_FC44:
    jsr sub_FCC0
    cmp #$07
    bcc loc_FC50
    lda #$04
    sta $0480,x
loc_FC50:
    jsr sub_DEF1
    rts
loc_FC54:
    bne loc_FC99
    dec $0106,x
    beq loc_FBEB
    jsr sub_FCC0
    pha
    cmp #$0A
    bne loc_FC8D
    lda $0480,x
    bne loc_FC8D
    lda $0420,x
    and #$40
    lsr a
    lsr a
    lsr a
    lsr a
    ora #$02
    sta $04
    clc
    lda #$08
    sta $0B
    jsr sub_E0AA
    jsr sub_F659
    lda #$26
    jsr queue_sound
    ldx $4A
    sec
    lda #$08
    jsr sub_E0CD
loc_FC8D:
    pla
    cmp #$0B
    bne loc_FC50
    lda #$00
    sta $0480,x
    beq loc_FC50
loc_FC99:
    lda $0106,x
    beq loc_FCA3
    dec $0106,x
    bne loc_FCB5
loc_FCA3:
    lda $0420,x
    ora #$10
    sta $0420,x
    lda $0520,x
    cmp #$9A
    bcc loc_FCB5
    jmp loc_FB43
loc_FCB5:
    lda #$00
    jsr sub_EDEB
    jsr sub_DEF1
    rts
dat_FCBE:
    .byte $11,$22

sub_FCC0:
    lda $0460,x
    pha
    tay
    lda dat_FCCD,y
    sta $0520,x
    pla
    rts
dat_FCCD:
    .byte $9A,$86,$7E,$76,$66,$67,$68,$66,$66,$67,$68,$66,$A5,$A0,$48,$A5
    .byte $A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$8C,$91,$4C,$FC,$FC,$A5
    .byte $A0,$48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$80,$91,$68
    .byte $85,$A1,$68,$85,$A0,$4C,$00,$C0,$A5,$A0,$48,$A5,$A1,$48,$A9,$04
    .byte $85,$A0,$20,$00,$C0,$20,$83,$91,$4C,$FC,$FC,$A5,$A0,$48,$A5,$A1
    .byte $48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$86,$91,$4C,$FC,$FC,$A5,$A0
    .byte $48,$A5,$A1,$48,$A9,$04,$85,$A0,$20,$00,$C0,$20,$89,$91,$4C,$FC
    .byte $FC,$A9,$01,$85,$85,$BC,$06,$01,$C0,$A0,$F0,$32,$C8,$C0,$A0,$D0
    .byte $28,$8A,$48,$A2,$10,$86,$4A,$A9,$01,$8D,$50,$05,$A9,$40,$8D,$30
    .byte $05,$A9,$80,$8D,$D0,$04,$8D,$30,$04,$A9,$03,$8D,$F0,$04,$A9,$02
    .byte $20,$6F,$E3,$68,$85,$4A,$AA,$A0,$A0,$98,$9D,$06,$01,$60,$BD,$16
    .byte $01,$C9,$FF,$F0,$1D,$FE,$16,$01,$BD,$16,$01,$29,$0F,$D0,$12,$A0
    .byte $03,$38,$B9,$7C,$03,$E9,$10,$B0,$02,$A9,$0F,$99,$7C,$03,$88,$10
    .byte $FA,$60,$A9,$00,$8D,$30,$04,$FE,$26,$01,$10,$F5,$A9,$FE,$85,$2B
    .byte $60,$60,$8D,$30,$04,$A9,$03,$8D,$F0,$04,$A9,$02,$20,$BB,$E3,$68
    .byte $85,$4A,$AA,$A0,$A0,$98,$9D,$06,$01,$60,$BD,$16,$01,$C9,$FF,$F0
    .byte $1D,$FE,$16,$01,$BD,$16,$01,$29,$0F,$D0,$12,$A0,$03,$38,$B9,$7C
    .byte $03,$E9,$10,$B0,$02,$A9,$0F,$99,$7C,$03,$88,$10,$FA,$60,$A9,$00
    .byte $8D,$30,$04,$FE,$26,$01,$10,$F5,$A9,$FE,$85,$2B,$60,$60,$55,$C3
    .byte $00,$00,$01,$A2,$40,$80,$41,$20,$04,$10,$04,$C0,$00,$01,$04,$00
    .byte $00,$00,$00,$11,$00,$04,$00,$50,$00,$10,$00,$05,$00,$00,$40,$00
    .byte $00,$01,$05,$20,$51,$0C,$04,$06,$04,$11,$40,$92,$10,$29,$10,$C4
    .byte $14,$4F,$40,$A2,$04,$04,$00,$28,$01,$43,$04,$09,$00,$10,$00,$41
    .byte $50,$69,$00,$80,$10,$8C,$14,$02,$40,$82,$05,$84,$40,$04,$10,$06
    .byte $11,$00,$00,$00,$15,$01,$00,$5A,$40,$80,$10,$00,$00,$01,$15,$02
    .byte $00,$00,$01,$A1,$10,$F8,$45,$FD,$05,$3C,$51,$0D,$00,$C4,$05,$62
    .byte $05,$45,$50,$6D,$00,$14,$14,$66,$01,$18,$00,$C2,$51,$20,$01,$C9
    .byte $10,$09,$00,$A8,$00,$26,$00,$02,$01,$50,$00,$08,$14,$82,$10,$12
    .byte $04,$00,$00,$00,$04,$00,$50,$00,$00,$09,$00,$80,$00,$80,$01,$00
    .byte $00,$82,$04,$BC,$01,$00,$04,$80,$41,$14,$01,$65,$40,$00,$00,$00
    .byte $00,$7E,$44,$C6,$00,$AE,$50,$A4,$00,$49,$11,$28,$00,$93,$04,$30
    .byte $40,$80,$14,$00,$01,$4E,$10,$82,$04,$0B,$11,$01,$04,$20,$01,$68
    .byte $11,$01,$00,$04,$40,$02,$40,$44,$14,$44,$00,$21,$10,$10,$01,$29
    .byte $05,$08,$00,$9B,$50,$1B,$51,$1A,$50,$0B,$15,$79,$05,$75,$15,$4B
    .byte $05,$68,$00,$09,$04,$B1,$05,$D4,$45,$0B,$01,$31,$11,$C9,$01,$09
    .byte $51,$DE,$41,$00,$44,$03,$41,$0C,$00,$14,$01,$00,$00,$08,$00,$A0
    .byte $00,$08,$01,$04,$00,$00,$10,$10,$01,$00,$10,$18,$40,$11,$01,$42
    .byte $00,$0D,$44,$40,$50,$74,$05,$2C,$00,$48,$10,$13,$01,$30,$40,$00
    .byte $04,$43,$10,$3E,$04,$40,$00,$20,$40,$24,$00,$03,$00,$04,$10,$39
    .byte $04,$00,$04,$10,$10,$08,$10,$A4,$00,$40,$50,$15,$01,$49,$40,$40
    .byte $10,$00,$10,$02,$00,$02,$40,$10,$44,$83,$15,$02,$00,$82,$10,$00
    .byte $00,$12,$48,$D4,$04,$F8,$51,$F6,$54,$D4,$11,$C8,$54,$41,$01,$E1
    .byte $10,$3D,$05,$20,$01,$48,$01,$80,$05,$AA,$51,$60,$00,$0C,$00,$48
    .byte $54,$08,$00

; Power-on / reset: PPU and APU off, wait two vblanks, MMC3 init.
reset:
    cld
    sei
    lda #$00
    sta PPUCTRL
    sta PPUMASK
    sta DMC_FREQ
    sta SND_CHN
    lda #$40
    sta JOY2_FRAMECTR
    ldx #$FF
    txs
    ldx #$02
loc_FF9A:
    lda PPUSTATUS
    bpl loc_FF9A
loc_FF9F:
    lda PPUSTATUS
    bmi loc_FF9F
    dex
    bpl loc_FF9A
    lda #$00
    sta MMC3_BANK_SELECT
    sta MMC3_BANK_DATA
    sta MMC3_IRQ_DISABLE
    lda PPUSTATUS
    lda #$10
    tax
loc_FFB8:
    sta PPUADDR
    sta PPUADDR
    eor #$10
    dex
    bne loc_FFB8
    lda #$07
    sta $09
    ldy #$00
    sty $08
    tya
loc_FFCC:
    sta ($08),y
    iny
    bne loc_FFCC
    dec $09
    bpl loc_FFCC
    ldx #$0C
    stx prg_bank_8000
    inx
    stx prg_bank_A000
    jsr apply_prg_banks
    jmp $8000                   ; target in a switchable bank
    .byte $E6,$05,$21,$00,$50,$51,$12,$01,$2C,$41,$25,$01,$BB,$44,$FA,$CD
    .byte $88,$3C,$33,$04,$00,$00,$08,$FD,$70,$C2,$80,$FF,$C1,$C3
