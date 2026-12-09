; Hardware registers

PPUCTRL            = $2000
PPUMASK            = $2001
PPUSTATUS          = $2002
OAMADDR            = $2003
OAMDATA            = $2004
PPUSCROLL          = $2005
PPUADDR            = $2006
PPUDATA            = $2007
SQ1_VOL            = $4000
SQ1_SWEEP          = $4001
SQ1_LO             = $4002
SQ1_HI             = $4003
SQ2_VOL            = $4004
SQ2_SWEEP          = $4005
SQ2_LO             = $4006
SQ2_HI             = $4007
TRI_LINEAR         = $4008
TRI_LO             = $400A
TRI_HI             = $400B
NOISE_VOL          = $400C
NOISE_LO           = $400E
NOISE_HI           = $400F
DMC_FREQ           = $4010
DMC_RAW            = $4011
DMC_START          = $4012
DMC_LEN            = $4013
OAMDMA             = $4014
SND_CHN            = $4015
JOY1               = $4016
JOY2_FRAMECTR      = $4017

; MMC3 registers (write-only; even/odd address pairs)

MMC3_BANK_SELECT   = $8000
MMC3_BANK_DATA     = $8001
MMC3_MIRRORING     = $A000
MMC3_PRG_RAM       = $A001
MMC3_IRQ_LATCH     = $C000
MMC3_IRQ_RELOAD    = $C001
MMC3_IRQ_DISABLE   = $E000
MMC3_IRQ_ENABLE    = $E001

; RAM (names from analysis)

pad1_held          = $10
pad2_held          = $11
pad1_pressed       = $12
pad2_pressed       = $13
pad1_prev          = $14
pad2_prev          = $15
sound_queue_len    = $4B
mmc3_select_shadow = $86
prg_bank_8000      = $A0
prg_bank_A000      = $A1
nmi_done           = $A4
frame_counter      = $A5
planet             = $A8
stage_in_planet    = $A9
area               = $AA
stage_step         = $AB
ppuctrl_shadow     = $AC
ppumask_shadow     = $AD
irq_vector         = $AE
lives              = $B5
sound_queue        = $03D8
