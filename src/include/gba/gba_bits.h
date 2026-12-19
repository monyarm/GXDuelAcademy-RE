// SPDX-License-Identifier: MIT
// Copyright 2005-2009 J Vijn
// From gbadev-org/libtonc@a1db8cc580c7cab15b5b264c0ac67f733cc5edd7, include/tonc_memdef.h (license: license.txt, MIT).
// Modified: the macros are renamed from tonc's prefixes to the GBATEK register names
// (DCNT_ -> DISPCNT_, BG_ -> BGCNT_ with CBB/SBB -> CHARBASE/SCREENBASE, ATTR0_ -> OBJ_ATTR0_, ...;
// the full map is tools/gen_gba_bits.py); values and comments are unchanged.
// The full MIT text is COPYING/libtonc.txt.

//
//  Memory map defines. All of them
//
//! \file tonc_memdef.h
//! \author J Vijn
//! \date 20060508 - 20080521
//
/* === NOTES ===
  * 20080521 : comms items taken from libgba
*/

#ifndef GBA_BITS_H
#define GBA_BITS_H

/*! \defgroup grpMemBits	Memory map bit(fields)
	\ingroup grpMemmap
	\brief List of all bit(field) definitions of memory mapped items.
*/

// --- Prefixes ---
// REG_DISPCNT		: DCNT
// REG_DISPSTAT		: DSTAT
// REG_BGxCNT		: BG
// REG_WIN_x		: WIN
// REG_MOSAIC		: MOS
// REG_BLDCNT		: BLD
// REG_SND1SWEEP	: SSW
// REG_SNDxCNT,		: SSQR
// REG_SNDxFREQ,	: SFREQ
// REG_SNDDMGCNT	: SDMG
// REG_SNDDSCNT		: SDS
// REG_SNDSTAT		: SSTAT
// REG_DMAxCNT		: DMA
// REG_TMxCNT		: TM
// REG_SIOCNT		: SIO(N/M/U)
// REG_RCNT			: R / GPIO
// REG_KEYINPUT		: KEY
// REG_KEYCNT		: KCNT
// REG_IE, REG_IF	: IRQ
// REG_WSCNT		: WS
// Regular SE		: SE
// OAM attr 0		: ATTR0
// OAM attr 1		: ATTR1
// OAM attr 2		: ATTR2

// --- REG_DISPCNT -----------------------------------------------------

/*!	\defgroup grpVideoDCNT	Display Control Flags
	\ingroup grpMemBits
	\brief	Bits for REG_DISPCNT
*/
/*!	\{	*/

#define DISPCNT_MODE0   0      //!< Mode 0; bg 0-4: reg
#define DISPCNT_MODE1   0x0001 //!< Mode 1; bg 0-1: reg; bg 2: affine
#define DISPCNT_MODE2   0x0002 //!< Mode 2; bg 2-3: affine
#define DISPCNT_MODE3   0x0003 //!< Mode 3; bg2: 240x160\@16 bitmap
#define DISPCNT_MODE4   0x0004 //!< Mode 4; bg2: 240x160\@8 bitmap
#define DISPCNT_MODE5   0x0005 //!< Mode 5; bg2: 160x128\@16 bitmap
#define DISPCNT_GB      0x0008 //!< (R) GBC indicator
#define DISPCNT_PAGE    0x0010 //!< Page indicator
#define DISPCNT_OAM_HBL 0x0020 //!< Allow OAM updates in HBlank
#define DISPCNT_OBJ_2D  0      //!< OBJ-VRAM as matrix
#define DISPCNT_OBJ_1D  0x0040 //!< OBJ-VRAM as array
#define DISPCNT_BLANK   0x0080 //!< Force screen blank
#define DISPCNT_BG0     0x0100 //!< Enable bg 0
#define DISPCNT_BG1     0x0200 //!< Enable bg 1
#define DISPCNT_BG2     0x0400 //!< Enable bg 2
#define DISPCNT_BG3     0x0800 //!< Enable bg 3
#define DISPCNT_OBJ     0x1000 //!< Enable objects
#define DISPCNT_WIN0    0x2000 //!< Enable window 0
#define DISPCNT_WIN1    0x4000 //!< Enable window 1
#define DISPCNT_WINOBJ  0x8000 //!< Enable object window

#define DISPCNT_MODE_MASK  0x0007
#define DISPCNT_MODE_SHIFT 0
#define DISPCNT_MODE(n)    ((n) << DISPCNT_MODE_SHIFT)

#define DISPCNT_LAYER_MASK  0x1F00
#define DISPCNT_LAYER_SHIFT 8
#define DISPCNT_LAYER(n)    ((n) << DISPCNT_LAYER_SHIFT)

#define DISPCNT_WIN_MASK  0xE000
#define DISPCNT_WIN_SHIFT 13
#define DISPCNT_WIN(n)    ((n) << DISPCNT_WIN_SHIFT)

#define DISPCNT_BUILD(mode, layer, win, obj1d, objhbl)                                            \
    ((((win) & 7) << 13) | (((layer) & 31) << 8) | (((obj1d) & 1) << 6) | (((objhbl) & 1) << 5) | \
     ((mode) & 7))

/*!	\}	/defgroup	*/

// --- REG_DISPSTAT ----------------------------------------------------

/*!	\defgroup grpVideoDSTAT	Display Status Flags
	\ingroup grpMemBits
	\brief	Bits for REG_DISPSTAT
*/
/*!	\{	*/

#define DISPSTAT_IN_VBL  0x0001 //!< Now in VBlank
#define DISPSTAT_IN_HBL  0x0002 //!< Now in HBlank
#define DISPSTAT_IN_VCT  0x0004 //!< Now in set VCount
#define DISPSTAT_VBL_IRQ 0x0008 //!< Enable VBlank irq
#define DISPSTAT_HBL_IRQ 0x0010 //!< Enable HBlank irq
#define DISPSTAT_VCT_IRQ 0x0020 //!< Enable VCount irq

#define DISPSTAT_VCT_MASK  0xFF00
#define DISPSTAT_VCT_SHIFT 8
#define DISPSTAT_VCT(n)    ((n) << DISPSTAT_VCT_SHIFT)

/*!	\}	/defgroup	*/

// --- REG_BGxCNT ------------------------------------------------------

/*!	\defgroup grpVideoBGCNT	Background Control Flags
	\ingroup grpMemBits
	\brief	Bits for REG_BGxCNT
*/
/*!	\{	*/

#define BGCNT_MOSAIC      0x0040 //!< Enable Mosaic
#define BGCNT_4BPP        0      //!< 4bpp (16 color) bg (no effect on affine bg)
#define BGCNT_8BPP        0x0080 //!< 8bpp (256 color) bg (no effect on affine bg)
#define BGCNT_WRAP        0x2000 //!< Wrap around edges of affine bgs
#define BGCNT_SIZE0       0
#define BGCNT_SIZE1       0x4000
#define BGCNT_SIZE2       0x8000
#define BGCNT_SIZE3       0xC000
#define BGCNT_REG_32x32   0      //!< reg bg, 32x32 (256x256 px)
#define BGCNT_REG_64x32   0x4000 //!< reg bg, 64x32 (512x256 px)
#define BGCNT_REG_32x64   0x8000 //!< reg bg, 32x64 (256x512 px)
#define BGCNT_REG_64x64   0xC000 //!< reg bg, 64x64 (512x512 px)
#define BGCNT_AFF_16x16   0      //!< affine bg, 16x16 (128x128 px)
#define BGCNT_AFF_32x32   0x4000 //!< affine bg, 32x32 (256x256 px)
#define BGCNT_AFF_64x64   0x8000 //!< affine bg, 64x64 (512x512 px)
#define BGCNT_AFF_128x128 0xC000 //!< affine bg, 128x128 (1024x1024 px)

#define BGCNT_PRIO_MASK  0x0003
#define BGCNT_PRIO_SHIFT 0
#define BGCNT_PRIO(n)    ((n) << BGCNT_PRIO_SHIFT)

#define BGCNT_CHARBASE_MASK  0x000C
#define BGCNT_CHARBASE_SHIFT 2
#define BGCNT_CHARBASE(n)    ((n) << BGCNT_CHARBASE_SHIFT)

#define BGCNT_SCREENBASE_MASK  0x1F00
#define BGCNT_SCREENBASE_SHIFT 8
#define BGCNT_SCREENBASE(n)    ((n) << BGCNT_SCREENBASE_SHIFT)

#define BGCNT_SIZE_MASK  0xC000
#define BGCNT_SIZE_SHIFT 14
#define BGCNT_SIZE(n)    ((n) << BGCNT_SIZE_SHIFT)

#define BGCNT_BUILD(cbb, sbb, size, bpp, prio, mos, wrap)                                                    \
    (((size) << 14) | (((wrap) & 1) << 13) | (((sbb) & 31) << 8) | (((bpp) & 8) << 4) | (((mos) & 1) << 6) | \
     (((cbb) & 3) << 2) | ((prio) & 3))

/*!	\}	*/

/*! \defgroup grpVideoGfx Graphic effects
	\ingroup grpMemBits
*/
/*!	\{	*/

// --- REG_WIN_x ------------------------------------------------------

//! \name Window macros
//\{

#define WINCNT_BG0 0x0001 //!< Windowed bg 0
#define WINCNT_BG1 0x0002 //!< Windowed bg 1
#define WINCNT_BG2 0x0004 //!< Windowed bg 2
#define WINCNT_BG3 0x0008 //!< Windowed bg 3
#define WINCNT_OBJ 0x0010 //!< Windowed objects
#define WINCNT_ALL 0x001F //!< All layers in window.
#define WINCNT_BLD 0x0020 //!< Windowed blending

#define WINCNT_LAYER_MASK  0x003F
#define WINCNT_LAYER_SHIFT 0
#define WINCNT_LAYER(n)    ((n) << WINCNT_LAYER_SHIFT)

#define WINCNT_BUILD(low, high) (((high) << 8) | (low))

#define WININ_BUILD(win0, win1) WINCNT_BUILD(win0, win1)

#define WINOUT_BUILD(out, obj) WINCNT_BUILD(out, obj)

//\}

// --- REG_MOSAIC ------------------------------------------------------

//! \name Mosaic macros
//\{

#define MOSAIC_BH_MASK  0x000F
#define MOSAIC_BH_SHIFT 0
#define MOSAIC_BH(n)    ((n) << MOSAIC_BH_SHIFT)

#define MOSAIC_BV_MASK  0x00F0
#define MOSAIC_BV_SHIFT 4
#define MOSAIC_BV(n)    ((n) << MOSAIC_BV_SHIFT)

#define MOSAIC_OH_MASK  0x0F00
#define MOSAIC_OH_SHIFT 8
#define MOSAIC_OH(n)    ((n) << MOSAIC_OH_SHIFT)

#define MOSAIC_OV_MASK  0xF000
#define MOSAIC_OV_SHIFT 12
#define MOSAIC_OV(n)    ((n) << MOSAIC_OV_SHIFT)

#define MOSAIC_BUILD(bh, bv, oh, ov) \
    ((((ov) & 15) << 12) | (((oh) & 15) << 8) | (((bv) & 15) << 4) | ((bh) & 15))

//\}

/*	\}	*/

// --- REG_BLDCNT ------------------------------------------------------

/*!	\defgroup grpVideoBLD	Blend Flags
	\ingroup grpMemBits
	\brief	Macros for REG_BLDCNT, REG_BLDY and REG_BLDALPHA
*/
/*!	\{	*/

//!\ name Blend control
//\{

#define BLDCNT_BG0      0x0001 //!< Blend bg 0
#define BLDCNT_BG1      0x0002 //!< Blend bg 1
#define BLDCNT_BG2      0x0004 //!< Blend bg 2
#define BLDCNT_BG3      0x0008 //!< Blend bg 3
#define BLDCNT_OBJ      0x0010 //!< Blend objects
#define BLDCNT_ALL      0x001F //!< All layers (except backdrop)
#define BLDCNT_BACKDROP 0x0020 //!< Blend backdrop
#define BLDCNT_OFF      0      //!< Blend mode is off
#define BLDCNT_STD      0x0040 //!< Normal alpha blend (with REG_EV)
#define BLDCNT_WHITE    0x0080 //!< Fade to white (with REG_Y)
#define BLDCNT_BLACK    0x00C0 //!< Fade to black (with REG_Y)

#define BLDCNT_TOP_MASK  0x003F
#define BLDCNT_TOP_SHIFT 0
#define BLDCNT_TOP(n)    ((n) << BLDCNT_TOP_SHIFT)

#define BLDCNT_MODE_MASK  0x00C0
#define BLDCNT_MODE_SHIFT 6
#define BLDCNT_MODE(n)    ((n) << BLDCNT_MODE_SHIFT)

#define BLDCNT_BOT_MASK  0x3F00
#define BLDCNT_BOT_SHIFT 8
#define BLDCNT_BOT(n)    ((n) << BLDCNT_BOT_SHIFT)

#define BLDCNT_BUILD(top, bot, mode) ((((bot) & 63) << 8) | (((mode) & 3) << 6) | ((top) & 63))

//\}

// --- REG_BLDALPHA ---

//! \name Blend weights

#define BLDCNT_EVA_MASK  0x001F
#define BLDCNT_EVA_SHIFT 0
#define BLDCNT_EVA(n)    ((n) << BLDCNT_EVA_SHIFT)

#define BLDCNT_EVB_MASK  0x1F00
#define BLDCNT_EVB_SHIFT 8
#define BLDCNT_EVB(n)    ((n) << BLDCNT_EVB_SHIFT)

#define BLDALPHA_BUILD(eva, evb) (((eva) & 31) | (((evb) & 31) << 8))

//\}

// --- REG_BLDY ---

//! \name Fade levels

#define BLDY_MASK  0x001F
#define BLDY_SHIFT 0
#define BLDY(n)    ((n) << BLD_EY_SHIFT)

#define BLDY_BUILD(ey) ((ey) & 31)

//\}

/*!	\}	*/

// --- REG_SND1SWEEP ---------------------------------------------------

/*!	\defgroup grpAudioSSW	Tone Generator, Sweep Flags
	\ingroup grpMemBits
	\brief	Bits for REG_SND1SWEEP (aka REG_SOUND1CNT_L)
*/
/*!	\{	*/

#define SOUND1CNT_L_INC 0      //!< Increasing sweep rate
#define SOUND1CNT_L_DEC 0x0008 //!< Decreasing sweep rate
#define SOUND1CNT_L_OFF 0x0008 //!< Disable sweep altogether

#define SOUND1CNT_L_SHIFT_MASK  0x0007
#define SOUND1CNT_L_SHIFT_SHIFT 0
#define SOUND1CNT_L_SHIFT(n)    ((n) << SOUND1CNT_L_SHIFT_SHIFT)

#define SOUND1CNT_L_TIME_MASK  0x0070
#define SOUND1CNT_L_TIME_SHIFT 4
#define SOUND1CNT_L_TIME(n)    ((n) << SOUND1CNT_L_TIME_SHIFT)

#define SOUND1CNT_L_BUILD(shift, dir, time) ((((time) & 7) << 4) | ((dir) << 3) | ((shift) & 7))

/*!	\}	/defgroup	*/

// --- REG_SND1CNT, REG_SND2CNT, REG_SND4CNT ---------------------------

/*!	\defgroup grpAudioSSQR	Tone Generator, Square Flags
	\ingroup grpMemBits
	\brief	Bits for REG_SND{1,2,4}CNT
	(aka REG_SOUND1CNT_H, REG_SOUND2CNT_L, REG_SOUND4CNT_L, respectively)
*/
/*!	\{	*/

#define SOUNDSQR_DUTY1_8 0      //!< 12.5% duty cycle (#-------)
#define SOUNDSQR_DUTY1_4 0x0040 //!< 25% duty cycle (##------)
#define SOUNDSQR_DUTY1_2 0x0080 //!< 50% duty cycle (####----)
#define SOUNDSQR_DUTY3_4 0x00C0 //!< 75% duty cycle (######--) Equivalent to 25%
#define SOUNDSQR_INC     0      //!< Increasing volume
#define SOUNDSQR_DEC     0x0800 //!< Decreasing volume

#define SOUNDSQR_LEN_MASK  0x003F
#define SOUNDSQR_LEN_SHIFT 0
#define SOUNDSQR_LEN(n)    ((n) << SOUNDSQR_LEN_SHIFT)

#define SOUNDSQR_DUTY_MASK  0x00C0
#define SOUNDSQR_DUTY_SHIFT 6
#define SOUNDSQR_DUTY(n)    ((n) << SOUNDSQR_DUTY_SHIFT)

#define SOUNDSQR_TIME_MASK  0x0700
#define SOUNDSQR_TIME_SHIFT 8
#define SOUNDSQR_TIME(n)    ((n) << SOUNDSQR_TIME_SHIFT)

#define SOUNDSQR_IVOL_MASK  0xF000
#define SOUNDSQR_IVOL_SHIFT 12
#define SOUNDSQR_IVOL(n)    ((n) << SOUNDSQR_IVOL_SHIFT)

#define SOUNDSQR_ENV_BUILD(ivol, dir, time) (((ivol) << 12) | ((dir) << 11) | (((time) & 7) << 8))

#define SOUNDSQR_BUILD(_ivol, dir, step, duty, len) \
    (SOUNDSQR_ENV_BUILD(ivol, dir, step) | (((duty) & 3) << 6) | ((len) & 63))

/*!	\}	/defgroup	*/

// --- REG_SND1FREQ, REG_SND2FREQ, REG_SND3FREQ ------------------------

/*!	\defgroup grpAudioSFREQ	Tone Generator, Frequency Flags
	\ingroup grpMemBits
	\brief	Bits for REG_SND{1-3}FREQ
	(aka REG_SOUND1CNT_X, REG_SOUND2CNT_H, REG_SOUND3CNT_X)
*/
/*!	\{	*/

#define SOUNDFREQ_HOLD  0      //!< Continuous play
#define SOUNDFREQ_TIMED 0x4000 //!< Timed play
#define SOUNDFREQ_RESET 0x8000 //!< Reset sound

#define SOUNDFREQ_RATE_MASK  0x07FF
#define SOUNDFREQ_RATE_SHIFT 0
#define SOUNDFREQ_RATE(n)    ((n) << SOUNDFREQ_RATE_SHIFT)

#define SOUNDFREQ_BUILD(rate, timed, reset) (((rate) & 0x7FF) | ((timed) << 14) | ((reset) << 15))

/*!	\}	/defgroup	*/

// --- REG_SNDDMGCNT ---------------------------------------------------

/*!	\defgroup grpAudioSDMG	Tone Generator, Control Flags
	\ingroup grpMemBits
	\brief	Bits for REG_SNDDMGCNT (aka REG_SOUNDCNT_L)
*/
/*!	\{	*/

#define SOUNDCNT_L_LSQR1  0x0100 //!< Enable channel 1 on left
#define SOUNDCNT_L_LSQR2  0x0200 //!< Enable channel 2 on left
#define SOUNDCNT_L_LWAVE  0x0400 //!< Enable channel 3 on left
#define SOUNDCNT_L_LNOISE 0x0800 //!< Enable channel 4 on left
#define SOUNDCNT_L_RSQR1  0x1000 //!< Enable channel 1 on right
#define SOUNDCNT_L_RSQR2  0x2000 //!< Enable channel 2 on right
#define SOUNDCNT_L_RWAVE  0x4000 //!< Enable channel 3 on right
#define SOUNDCNT_L_RNOISE 0x8000 //!< Enable channel 4 on right

#define SOUNDCNT_L_LVOL_MASK  0x0007
#define SOUNDCNT_L_LVOL_SHIFT 0
#define SOUNDCNT_L_LVOL(n)    ((n) << SOUNDCNT_L_LVOL_SHIFT)

#define SOUNDCNT_L_RVOL_MASK  0x0070
#define SOUNDCNT_L_RVOL_SHIFT 4
#define SOUNDCNT_L_RVOL(n)    ((n) << SOUNDCNT_L_RVOL_SHIFT)

// Unshifted values
#define SOUNDCNT_L_SQR1  0x01
#define SOUNDCNT_L_SQR2  0x02
#define SOUNDCNT_L_WAVE  0x04
#define SOUNDCNT_L_NOISE 0x08

#define SOUNDCNT_L_BUILD(_lmode, _rmode, _lvol, _rvol) \
    (((_rmode) << 12) | ((_lmode) << 8) | (((_rvol) & 7) << 4) | ((_lvol) & 7))

#define SOUNDCNT_L_BUILD_LR(_mode, _vol) SOUNDCNT_L_BUILD(_mode, _mode, _vol, _vol)

/*!	\}	/defgroup	*/

// --- REG_SNDDSCNT ----------------------------------------------------

/*!	\defgroup grpAudioSDS	Direct Sound Flags
	\ingroup grpMemBits
	\brief	Bits for REG_SNDDSCNT (aka REG_SOUNDCNT_H)
*/
/*!	\{	*/

#define SOUNDCNT_H_DMG25  0      //!< Tone generators at 25% volume
#define SOUNDCNT_H_DMG50  0x0001 //!< Tone generators at 50% volume
#define SOUNDCNT_H_DMG100 0x0002 //!< Tone generators at 100% volume
#define SOUNDCNT_H_A50    0      //!< Direct Sound A at 50% volume
#define SOUNDCNT_H_A100   0x0004 //!< Direct Sound A at 100% volume
#define SOUNDCNT_H_B50    0      //!< Direct Sound B at 50% volume
#define SOUNDCNT_H_B100   0x0008 //!< Direct Sound B at 100% volume
#define SOUNDCNT_H_AR     0x0100 //!< Enable Direct Sound A on right
#define SOUNDCNT_H_AL     0x0200 //!< Enable Direct Sound A on left
#define SOUNDCNT_H_ATMR0  0      //!< Direct Sound A to use timer 0
#define SOUNDCNT_H_ATMR1  0x0400 //!< Direct Sound A to use timer 1
#define SOUNDCNT_H_ARESET 0x0800 //!< Reset FIFO of Direct Sound A
#define SOUNDCNT_H_BR     0x1000 //!< Enable Direct Sound B on right
#define SOUNDCNT_H_BL     0x2000 //!< Enable Direct Sound B on left
#define SOUNDCNT_H_BTMR0  0      //!< Direct Sound B to use timer 0
#define SOUNDCNT_H_BTMR1  0x4000 //!< Direct Sound B to use timer 1
#define SOUNDCNT_H_BRESET 0x8000 //!< Reset FIFO of Direct Sound B

/*!	\}	/defgroup	*/

// --- REG_SNDSTAT -----------------------------------------------------

/*!	\defgroup grpAudioSSTAT	Sound Status Flags
	\ingroup grpMemBits
	\brief	Bits for REG_SNDSTAT (and REG_SOUNDCNT_X)
*/
/*!	\{	*/

#define SOUNDCNT_X_SQR1    0x0001 //!< (R) Channel 1 status
#define SOUNDCNT_X_SQR2    0x0002 //!< (R) Channel 2 status
#define SOUNDCNT_X_WAVE    0x0004 //!< (R) Channel 3 status
#define SOUNDCNT_X_NOISE   0x0008 //!< (R) Channel 4 status
#define SOUNDCNT_X_DISABLE 0      //!< Disable sound
#define SOUNDCNT_X_ENABLE  0x0080 //!< Enable sound. NOTE: enable before using any other sound regs

/*!	\}	/defgroup	*/

// --- REG_DMAxCNT -----------------------------------------------------

/*!	\defgroup grpAudioDMA	DMA Control Flags
	\ingroup grpMemBits
	\brief	Bits for REG_DMAxCNT
*/
/*!	\{	*/

#define DMACNT_DST_INC    0          //!< Incrementing destination address
#define DMACNT_DST_DEC    0x00200000 //!< Decrementing destination
#define DMACNT_DST_FIXED  0x00400000 //!< Fixed destination
#define DMACNT_DST_RELOAD 0x00600000 //!< Increment destination, reset after full run
#define DMACNT_SRC_INC    0          //!< Incrementing source address
#define DMACNT_SRC_DEC    0x00800000 //!< Decrementing source address
#define DMACNT_SRC_FIXED  0x01000000 //!< Fixed source address
#define DMACNT_REPEAT     0x02000000 //!< Repeat transfer at next start condition
#define DMACNT_16         0          //!< Transfer by halfword
#define DMACNT_32         0x04000000 //!< Transfer by word
#define DMACNT_AT_NOW     0          //!< Start transfer now
#define DMACNT_GAMEPAK    0x08000000 //!< Gamepak DRQ
#define DMACNT_AT_VBLANK  0x10000000 //!< Start transfer at VBlank
#define DMACNT_AT_HBLANK  0x20000000 //!< Start transfer at HBlank
#define DMACNT_AT_SPECIAL 0x30000000 //!< Start copy at 'special' condition. Channel dependent
#define DMACNT_AT_FIFO    0x30000000 //!< Start at FIFO empty (DMA0/DMA1)
#define DMACNT_AT_REFRESH 0x30000000 //!< VRAM special; start at VCount=2 (DMA3)
#define DMACNT_IRQ        0x40000000 //!< Enable DMA irq
#define DMACNT_ENABLE     0x80000000 //!< Enable DMA

#define DMACNT_COUNT_MASK  0x0000FFFF
#define DMACNT_COUNT_SHIFT 0
#define DMACNT_COUNT(n)    ((n) << DMACNT_COUNT_SHIFT)

// \name Extra
//\{

#define DMACNT_NOW   (DMACNT_ENABLE | DMACNT_AT_NOW)
#define DMACNT_16NOW (DMACNT_NOW | DMACNT_16)
#define DMACNT_32NOW (DMACNT_NOW | DMACNT_32)

// copies
#define DMACNT_CPY16 (DMACNT_NOW | DMACNT_16)
#define DMACNT_CPY32 (DMACNT_NOW | DMACNT_32)

// fills
#define DMACNT_FILL16 (DMACNT_NOW | DMACNT_SRC_FIXED | DMACNT_16)
#define DMACNT_FILL32 (DMACNT_NOW | DMACNT_SRC_FIXED | DMACNT_32)

#define DMACNT_HDMA (DMACNT_ENABLE | DMACNT_REPEAT | DMACNT_AT_HBLANK | DMACNT_DST_RELOAD)

//\}

/*!	\}	/defgroup	*/

// --- REG_TMxCNT ------------------------------------------------------

/*!	\defgroup grpTimerTM	Timer Control Flags
	\ingroup grpMemBits
	\brief	Bits for REG_TMxCNT
*/
/*!	\{	*/

#define TMCNT_FREQ_SYS  0      //!< System clock timer (16.7 Mhz)
#define TMCNT_FREQ_1    0      //!< 1 cycle/tick (16.7 Mhz)
#define TMCNT_FREQ_64   0x0001 //!< 64 cycles/tick (262 kHz)
#define TMCNT_FREQ_256  0x0002 //!< 256 cycles/tick (66 kHz)
#define TMCNT_FREQ_1024 0x0003 //!< 1024 cycles/tick (16 kHz)
#define TMCNT_CASCADE   0x0004 //!< Increment when preceding timer overflows
#define TMCNT_IRQ       0x0040 //!< Enable timer irq
#define TMCNT_ENABLE    0x0080 //!< Enable timer

#define TMCNT_FREQ_MASK  0x0003
#define TMCNT_FREQ_SHIFT 0
#define TMCNT_FREQ(n)    ((n) << TMCNT_FREQ_SHIFT)

/*!	\}	/defgroup	*/

// --- REG_SIOCNT ----------------------------------------------------------

/*!	\defgroup grpSioCnt	Serial I/O Control
	\ingroup grpMemBits
	\brief	Bits for REG_TMxCNT
*/
/*!	\{	*/

//!	\name General SIO bits.
//\{
#define SIOCNT_MODE_8BIT  0x0000 //!< Normal comm mode, 8-bit.
#define SIOCNT_MODE_32BIT 0x1000 //!< Normal comm mode, 32-bit.
#define SIOCNT_MODE_MULTI 0x2000 //!< Multi-play comm mode.
#define SIOCNT_MODE_UART  0x3000 //!< UART comm mode.

#define SIOCNT_SI_HIGH 0x0004
#define SIOCNT_IRQ     0x4000 //!< Enable serial irq.

#define SIOCNT_MODE_MASK  0x3000
#define SIOCNT_MODE_SHIFT 12
#define SIOCNT_MODE(n)    ((n) << SIOCNT_MODE_SHIFT)
//\}

//!	\name Normal mode bits. UNTESTED.
//\{
#define SIOCNT_NORMAL_CLK_EXT 0x0000 //!< Slave unit; use external clock (default).
#define SIOCNT_NORMAL_CLK_INT 0x0001 //!< Master unit; use internal clock.

#define SIOCNT_NORMAL_256KHZ 0x0000 //!< 256 kHz clockspeed (default).
#define SIOCNT_NORMAL_2MHZ   0x0002 //!< 2 MHz clockspeed.

#define SIOCNT_NORMAL_RECV_HIGH 0x0004 //!< SI high; opponent ready to receive (R).
#define SIOCNT_NORMAL_SEND_HIGH 0x0008 //!< SO high; ready to transfer.

#define SIOCNT_NORMAL_ENABLE 0x0080 //!< Start transfer/transfer enabled.
//\}

//!	\name Multiplayer mode bits. UNTESTED.
//\{
#define SIOCNT_MULTI_9600   0x0000 //!< Baud rate,   9.6 kbps.
#define SIOCNT_MULTI_38400  0x0001 //!< Baud rate,  38.4 kbps.
#define SIOCNT_MULTI_57600  0x0002 //!< Baud rate,  57.6 kbps.
#define SIOCNT_MULTI_115200 0x0003 //!< Baud rate, 115.2 kbps.

#define SIOCNT_MULTI_SI        0x0004 //!< SI port (R).
#define SIOCNT_MULTI_SLAVE     0x0004 //!< Not the master (R).
#define SIOCNT_MULTI_SD        0x0008 //!< SD port (R).
#define SIOCNT_MULTI_CONNECTED 0x0008 //!< All GBAs connected (R)

#define SIOCNT_MULTI_ERROR  0x0040 //!< Error in transfer (R).
#define SIOCNT_MULTI_ENABLE 0x0080 //!< Start transfer/transfer enabled.

#define SIOCNT_MULTI_BAUD_MASK  0x0003
#define SIOCNT_MULTI_BAUD_SHIFT 0
#define SIOCNT_MULTI_BAUD(n)    ((n) << SIOCNT_MULTI_BAUD_SHIFT)

#define SIOCNT_MULTI_ID_MASK  0x0030 //!< Multi-player ID mask (R)
#define SIOCNT_MULTI_ID_SHIFT 4
#define SIOCNT_MULTI_ID(n)    ((n) << SIOCNT_MULTI_ID_SHIFT)
//\}

//!	\name UART mode bits. UNTESTED.
//!\{
#define SIOCNT_UART_9600   0x0000 //!< Baud rate,   9.6 kbps.
#define SIOCNT_UART_38400  0x0001 //!< Baud rate,  38.4 kbps.
#define SIOCNT_UART_57600  0x0002 //!< Baud rate,  57.6 kbps.
#define SIOCNT_UART_115200 0x0003 //!< Baud rate, 115.2 kbps.

#define SIOCNT_UART_CTS         0x0004 //!< CTS enable.
#define SIOCNT_UART_PARITY_EVEN 0x0000 //!< Use even parity.
#define SIOCNT_UART_PARITY_ODD  0x0008 //!< Use odd parity.
#define SIOCNT_UART_SEND_FULL   0x0010 //!< Send data is full (R).
#define SIOCNT_UART_RECV_EMPTY  0x0020 //!< Receive data is empty (R).
#define SIOCNT_UART_ERROR       0x0040 //!< Error in transfer (R).
#define SIOCNT_UART_7BIT        0x0000 //!< Data is 7bits long.
#define SIOCNT_UART_8BIT        0x0080 //!< Data is 8bits long.
#define SIOCNT_UART_SEND        0x0100 //!< Start sending data.
#define SIOCNT_UART_RECV        0x0200 //!< Start receiving data.

#define SIOCNT_UART_BAUD_MASK  0x0003
#define SIOCNT_UART_BAUD_SHIFT 0
#define SIOCNT_UART_BAUD(n)    ((n) << SIOCNT_UART_BAUD_SHIFT)
//\}

/*!	\}	*/

/*!	\defgroup grpCommR		Comm control.
	\ingroup grpMemBits
	\brief	Communication mode select and general purpose I/O (REG_RCNT).
*/
/*!	\{	*/

//!	\name Communication mode select.
//\{
#define RCNT_MODE_NORMAL 0x0000 //!< Normal mode.
#define RCNT_MODE_MULTI  0x0000 //!< Multiplayer mode.
#define RCNT_MODE_UART   0x0000 //!< UART mode.
#define RCNT_MODE_GPIO   0x8000 //!< General purpose mode.
#define RCNT_MODE_JOYBUS 0xC000 //!< JOY mode.

#define RCNT_MODE_MASK  0xC000
#define RCNT_MODE_SHIFT 14
#define RCNT_MODE(n)    ((n) << RCNT_MODE_SHIFT)
//\}

//!	\name General purpose I/O data
//\{
#define GPIO_SC        0x0001 // Data
#define GPIO_SD        0x0002
#define GPIO_SI        0x0004
#define GPIO_SO        0x0008
#define GPIO_SC_IO     0x0010 // Select I/O
#define GPIO_SD_IO     0x0020
#define GPIO_SI_IO     0x0040
#define GPIO_SO_IO     0x0080
#define GPIO_SC_INPUT  0x0000 // Input setting
#define GPIO_SD_INPUT  0x0000
#define GPIO_SI_INPUT  0x0000
#define GPIO_SO_INPUT  0x0000
#define GPIO_SC_OUTPUT 0x0010 // Output setting
#define GPIO_SD_OUTPUT 0x0020
#define GPIO_SI_OUTPUT 0x0040
#define GPIO_SO_OUTPUT 0x0080

#define GPIO_IRQ 0x0100 //! Interrupt on SI.
//\}

/*!	\}	*/

// --- REG_KEYINPUT --------------------------------------------------------

/*!	\defgroup grpInputKEY	Key Flags
	\ingroup grpMemBits
	\brief	Bits for REG_KEYINPUT and REG_KEYCNT
*/
/*!	\{	*/

#define KEY_A      0x0001 //!< Button A
#define KEY_B      0x0002 //!< Button B
#define KEY_SELECT 0x0004 //!< Select button
#define KEY_START  0x0008 //!< Start button
#define KEY_RIGHT  0x0010 //!< Right D-pad
#define KEY_LEFT   0x0020 //!< Left D-pad
#define KEY_UP     0x0040 //!< Up D-pad
#define KEY_DOWN   0x0080 //!< Down D-pad
#define KEY_R      0x0100 //!< Shoulder R
#define KEY_L      0x0200 //!< Shoulder L

#define KEY_ACCEPT 0x0009 //!< Accept buttons: A or start
#define KEY_CANCEL 0x0002 //!< Cancel button: B (well, it usually is)
#define KEY_RESET  0x030C //!< St+Se+L+R

#define KEY_FIRE     0x0003 //!< Fire buttons: A or B
#define KEY_SPECIAL  0x000C //!< Special buttons: Select or Start
#define KEY_DIR      0x00F0 //!< Directions: left, right, up down
#define KEY_SHOULDER 0x0300 //!< L or R

#define KEY_ANY 0x03FF //!< Here's the Any key :)

#define KEY_MASK 0x03FF

/*!	\}	/defgroup	*/

// --- REG_KEYCNT ------------------------------------------------------

/*!	\defgroup grpInputKCNT	Key Control Flags
	\ingroup grpMemBits
	\brief	Bits for REG_KEYCNT
*/

/*!	\{	*/

#define KEYCNT_IRQ 0x4000 //!< Enable key irq
#define KEYCNT_OR  0      //!< Interrupt on any of selected keys
#define KEYCNT_AND 0x8000 //!< Interrupt on all of selected keys

/*!	\}	/defgroup	*/

// --- REG_IE, REG_IF, REG_IF_BIOS -------------------------------------

/*!	\defgroup grpIrqIRQ	Interrupt Flags
	\ingroup grpMemBits
	\brief	Bits for REG_IE, REG_IF and REG_IFBIOS
*/
/*!	\{	*/

#define IE_VBLANK  0x0001 //!< Catch VBlank irq
#define IE_HBLANK  0x0002 //!< Catch HBlank irq
#define IE_VCOUNT  0x0004 //!< Catch VCount irq
#define IE_TIMER0  0x0008 //!< Catch timer 0 irq
#define IE_TIMER1  0x0010 //!< Catch timer 1 irq
#define IE_TIMER2  0x0020 //!< Catch timer 2 irq
#define IE_TIMER3  0x0040 //!< Catch timer 3 irq
#define IE_SERIAL  0x0080 //!< Catch serial comm irq
#define IE_DMA0    0x0100 //!< Catch DMA 0 irq
#define IE_DMA1    0x0200 //!< Catch DMA 1 irq
#define IE_DMA2    0x0400 //!< Catch DMA 2 irq
#define IE_DMA3    0x0800 //!< Catch DMA 3 irq
#define IE_KEYPAD  0x1000 //!< Catch key irq
#define IE_GAMEPAK 0x2000 //!< Catch cart irq

/*!	\}	/defgroup	*/

// --- REG_WSCNT -------------------------------------------------------

/*!	\defgroup grpMiscWS	Waitstate Control Flags
	\ingroup grpMemBits
	\brief	Bits for REG_WAITCNT
*/
/*!	\{	*/

#define WAITCNT_SRAM_4   0
#define WAITCNT_SRAM_3   0x0001
#define WAITCNT_SRAM_2   0x0002
#define WAITCNT_SRAM_8   0x0003
#define WAITCNT_ROM0_N4  0
#define WAITCNT_ROM0_N3  0x0004
#define WAITCNT_ROM0_N2  0x0008
#define WAITCNT_ROM0_N8  0x000C
#define WAITCNT_ROM0_S2  0
#define WAITCNT_ROM0_S1  0x0010
#define WAITCNT_ROM1_N4  0
#define WAITCNT_ROM1_N3  0x0020
#define WAITCNT_ROM1_N2  0x0040
#define WAITCNT_ROM1_N8  0x0060
#define WAITCNT_ROM1_S4  0
#define WAITCNT_ROM1_S1  0x0080
#define WAITCNT_ROM2_N4  0
#define WAITCNT_ROM2_N3  0x0100
#define WAITCNT_ROM2_N2  0x0200
#define WAITCNT_ROM2_N8  0x0300
#define WAITCNT_ROM2_S8  0
#define WAITCNT_ROM2_S1  0x0400
#define WAITCNT_PHI_OFF  0
#define WAITCNT_PHI_4    0x0800
#define WAITCNT_PHI_2    0x1000
#define WAITCNT_PHI_1    0x1800
#define WAITCNT_PREFETCH 0x4000
#define WAITCNT_GBA      0
#define WAITCNT_CGB      0x8000

#define WAITCNT_STANDARD 0x4317

/*!	\}	/defgroup	*/

// --- Reg screen entries ----------------------------------------------

/*!	\defgroup grpVideoSE	Screen-entry Flags
	\ingroup grpMemBits
*/
/*!	\{	*/

#define SCREEN_HFLIP 0x0400 //!< Horizontal flip
#define SCREEN_VFLIP 0x0800 //!< Vertical flip

#define SCREEN_ID_MASK  0x03FF
#define SCREEN_ID_SHIFT 0
#define SCREEN_ID(n)    ((n) << SCREEN_ID_SHIFT)

#define SCREEN_FLIP_MASK  0x0C00
#define SCREEN_FLIP_SHIFT 10
#define SCREEN_FLIP(n)    ((n) << SCREEN_FLIP_SHIFT)

#define SCREEN_PALBANK_MASK  0xF000
#define SCREEN_PALBANK_SHIFT 12
#define SCREEN_PALBANK(n)    ((n) << SCREEN_PALBANK_SHIFT)

#define SCREEN_BUILD(id, PALBANK, hflip, vflip) \
    (((id) & 0x03FF) | (((hflip) & 1) << 10) | (((vflip) & 1) << 11) | ((PALBANK) << 12))

/*!	\}	/defgroup	*/

// --- OAM attribute 0 -------------------------------------------------

/*!	\defgroup grpVideoAttr0	Object Attribute 0 Flags
	\ingroup grpMemBits
*/
/*!	\{	*/

#define OBJ_ATTR0_REG         0      //!< Regular object
#define OBJ_ATTR0_AFF         0x0100 //!< Affine object
#define OBJ_ATTR0_HIDE        0x0200 //!< Inactive object
#define OBJ_ATTR0_AFF_DBL     0x0300 //!< Double-size affine object
#define OBJ_ATTR0_AFF_DBL_BIT 0x0200
#define OBJ_ATTR0_BLEND       0x0400 //!< Enable blend
#define OBJ_ATTR0_WINDOW      0x0800 //!< Use for object window
#define OBJ_ATTR0_MOSAIC      0x1000 //!< Enable mosaic
#define OBJ_ATTR0_4BPP        0      //!< Use 4bpp (16 color) tiles
#define OBJ_ATTR0_8BPP        0x2000 //!< Use 8bpp (256 color) tiles
#define OBJ_ATTR0_SQUARE      0      //!< Square shape
#define OBJ_ATTR0_WIDE        0x4000 //!< Wide shape (height &lt; width)
#define OBJ_ATTR0_TALL        0x8000 //!< Tall shape (height &gt; width)

#define OBJ_ATTR0_Y_MASK  0x00FF
#define OBJ_ATTR0_Y_SHIFT 0
#define OBJ_ATTR0_Y(n)    ((n) << OBJ_ATTR0_Y_SHIFT)

#define OBJ_ATTR0_MODE_MASK  0x0300
#define OBJ_ATTR0_MODE_SHIFT 8
#define OBJ_ATTR0_MODE(n)    ((n) << OBJ_ATTR0_MODE_SHIFT)

#define OBJ_ATTR0_SHAPE_MASK  0xC000
#define OBJ_ATTR0_SHAPE_SHIFT 14
#define OBJ_ATTR0_SHAPE(n)    ((n) << OBJ_ATTR0_SHAPE_SHIFT)

#define OBJ_ATTR0_BUILD(y, shape, bpp, mode, mos, bld, win)                                                \
    (((y) & 255) | (((mode) & 3) << 8) | (((bld) & 1) << 10) | (((win) & 1) << 11) | (((mos) & 1) << 12) | \
     (((bpp) & 8) << 10) | (((shape) & 3) << 14))

/*!	\}	/defgroup	*/

// --- OAM attribute 1 -------------------------------------------------

/*!	\defgroup grpVideoAttr1	Object Attribute 1 Flags
	\ingroup grpMemBits
*/
/*!	\{	*/

#define OBJ_ATTR1_HFLIP 0x1000 //!< Horizontal flip (reg obj only)
#define OBJ_ATTR1_VFLIP 0x2000 //!< Vertical flip (reg obj only)
// Base sizes
#define OBJ_ATTR1_SIZE_8  0
#define OBJ_ATTR1_SIZE_16 0x4000
#define OBJ_ATTR1_SIZE_32 0x8000
#define OBJ_ATTR1_SIZE_64 0xC000
// Square sizes
#define OBJ_ATTR1_SIZE_8x8   0      //!< Size flag for  8x8 px object
#define OBJ_ATTR1_SIZE_16x16 0x4000 //!< Size flag for 16x16 px object
#define OBJ_ATTR1_SIZE_32x32 0x8000 //!< Size flag for 32x32 px object
#define OBJ_ATTR1_SIZE_64x64 0xC000 //!< Size flag for 64x64 px object
// Tall sizes
#define OBJ_ATTR1_SIZE_8x16  0      //!< Size flag for  8x16 px object
#define OBJ_ATTR1_SIZE_8x32  0x4000 //!< Size flag for  8x32 px object
#define OBJ_ATTR1_SIZE_16x32 0x8000 //!< Size flag for 16x32 px object
#define OBJ_ATTR1_SIZE_32x64 0xC000 //!< Size flag for 32x64 px object
// Wide sizes
#define OBJ_ATTR1_SIZE_16x8  0      //!< Size flag for 16x8 px object
#define OBJ_ATTR1_SIZE_32x8  0x4000 //!< Size flag for 32x8 px object
#define OBJ_ATTR1_SIZE_32x16 0x8000 //!< Size flag for 32x16 px object
#define OBJ_ATTR1_SIZE_64x32 0xC000 //!< Size flag for 64x64 px object

#define OBJ_ATTR1_X_MASK  0x01FF
#define OBJ_ATTR1_X_SHIFT 0
#define OBJ_ATTR1_X(n)    ((n) << OBJ_ATTR1_X_SHIFT)

#define OBJ_ATTR1_AFF_ID_MASK  0x3E00
#define OBJ_ATTR1_AFF_ID_SHIFT 9
#define OBJ_ATTR1_AFF_ID(n)    ((n) << OBJ_ATTR1_AFF_ID_SHIFT)

#define OBJ_ATTR1_FLIP_MASK  0x3000
#define OBJ_ATTR1_FLIP_SHIFT 12
#define OBJ_ATTR1_FLIP(n)    ((n) << OBJ_ATTR1_FLIP_SHIFT)

#define OBJ_ATTR1_SIZE_MASK  0xC000
#define OBJ_ATTR1_SIZE_SHIFT 14
#define OBJ_ATTR1_SIZE(n)    ((n) << OBJ_ATTR1_SIZE_SHIFT)

#define OBJ_ATTR1_BUILDR(x, size, hflip, vflip) \
    (((x) & 511) | (((hflip) & 1) << 12) | (((vflip) & 1) << 13) | (((size) & 3) << 14))

#define OBJ_ATTR1_BUILDA(x, size, affid) (((x) & 511) | (((affid) & 31) << 9) | (((size) & 3) << 14))

/*!	\}	/defgroup	*/

// --- OAM attribute 2 -------------------------------------------------

/*!	\defgroup grpVideoAttr2	Object Attribute 2 Flags
	\ingroup grpMemBits
*/
/*!	\{	*/

#define OBJ_ATTR2_ID_MASK  0x03FF
#define OBJ_ATTR2_ID_SHIFT 0
#define OBJ_ATTR2_ID(n)    ((n) << OBJ_ATTR2_ID_SHIFT)

#define OBJ_ATTR2_PRIO_MASK  0x0C00
#define OBJ_ATTR2_PRIO_SHIFT 10
#define OBJ_ATTR2_PRIO(n)    ((n) << OBJ_ATTR2_PRIO_SHIFT)

#define OBJ_ATTR2_PALBANK_MASK  0xF000
#define OBJ_ATTR2_PALBANK_SHIFT 12
#define OBJ_ATTR2_PALBANK(n)    ((n) << OBJ_ATTR2_PALBANK_SHIFT)

#define OBJ_ATTR2_BUILD(id, pb, prio) (((id) & 0x3FF) | (((pb) & 15) << 12) | (((prio) & 3) << 10))

/*!	\}	//defgroup	*/

#endif // GBA_BITS_H
