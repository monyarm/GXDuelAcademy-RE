@ GBA memory map and I/O registers (names as in GBATEK).  Included by const.inc;
@ tools/name_literals.py --hardware writes literals with these names.

@ Memory regions
.equ PLTT,          0x05000000   @ BG palette RAM
.equ OBJ_PLTT,      0x05000200   @ OBJ palette RAM
.equ VRAM,          0x06000000
.equ OBJ_VRAM,      0x06010000   @ OBJ tiles (BG modes 0-2)
.equ OAM,           0x07000000
.equ SRAM,          0x0E000000   @ cartridge SRAM (the save)

@ BIOS / startup (IWRAM)
.equ INTR_VECTOR,   0x03007FFC   @ the BIOS jumps through this word on interrupts
.equ SOFT_RESET_FLAG, 0x03007FFA @ the byte SWI SoftReset reads: 0 restarts from ROM
.equ STACK_SYS_TOP, 0x03007800   @ system-mode sp set by crt0
.equ STACK_IRQ_TOP, 0x03007E00   @ IRQ-mode sp set by crt0

@ LCD
.equ REG_DISPCNT,   0x04000000
.equ REG_DISPSTAT,  0x04000004
.equ REG_VCOUNT,    0x04000006
.equ REG_BG0CNT,    0x04000008
.equ REG_BG1CNT,    0x0400000A
.equ REG_BG2CNT,    0x0400000C
.equ REG_BG3CNT,    0x0400000E
.equ REG_BG0HOFS,   0x04000010
.equ REG_BG0VOFS,   0x04000012
.equ REG_BG1HOFS,   0x04000014
.equ REG_BG1VOFS,   0x04000016
.equ REG_BG2HOFS,   0x04000018
.equ REG_BG2VOFS,   0x0400001A
.equ REG_BG3HOFS,   0x0400001C
.equ REG_BG3VOFS,   0x0400001E
.equ REG_BG2PA,     0x04000020
.equ REG_BG2PB,     0x04000022
.equ REG_BG2PC,     0x04000024
.equ REG_BG2PD,     0x04000026
.equ REG_BG2X,      0x04000028
.equ REG_BG2Y,      0x0400002C
.equ REG_BG3PA,     0x04000030
.equ REG_BG3PB,     0x04000032
.equ REG_BG3PC,     0x04000034
.equ REG_BG3PD,     0x04000036
.equ REG_BG3X,      0x04000038
.equ REG_BG3Y,      0x0400003C
.equ REG_WIN0H,     0x04000040
.equ REG_WIN1H,     0x04000042
.equ REG_WIN0V,     0x04000044
.equ REG_WIN1V,     0x04000046
.equ REG_WININ,     0x04000048
.equ REG_WINOUT,    0x0400004A
.equ REG_MOSAIC,    0x0400004C
.equ REG_BLDCNT,    0x04000050
.equ REG_BLDALPHA,  0x04000052
.equ REG_BLDY,      0x04000054

@ Sound
.equ REG_SOUND1CNT_L, 0x04000060
.equ REG_SOUND1CNT_H, 0x04000062
.equ REG_SOUND1CNT_X, 0x04000064
.equ REG_SOUND2CNT_L, 0x04000068
.equ REG_SOUND2CNT_H, 0x0400006C
.equ REG_SOUND3CNT_L, 0x04000070
.equ REG_SOUND3CNT_H, 0x04000072
.equ REG_SOUND3CNT_X, 0x04000074
.equ REG_SOUND4CNT_L, 0x04000078
.equ REG_SOUND4CNT_H, 0x0400007C
.equ REG_SOUNDCNT_L,  0x04000080
.equ REG_SOUNDCNT_H,  0x04000082
.equ REG_SOUNDCNT_X,  0x04000084
.equ REG_SOUNDBIAS,   0x04000088
.equ REG_WAVE_RAM,    0x04000090
.equ REG_FIFO_A,      0x040000A0
.equ REG_FIFO_B,      0x040000A4

@ DMA
.equ REG_DMA0SAD,   0x040000B0
.equ REG_DMA0DAD,   0x040000B4
.equ REG_DMA0CNT_L, 0x040000B8
.equ REG_DMA0CNT_H, 0x040000BA
.equ REG_DMA1SAD,   0x040000BC
.equ REG_DMA1DAD,   0x040000C0
.equ REG_DMA1CNT_L, 0x040000C4
.equ REG_DMA1CNT_H, 0x040000C6
.equ REG_DMA2SAD,   0x040000C8
.equ REG_DMA2DAD,   0x040000CC
.equ REG_DMA2CNT_L, 0x040000D0
.equ REG_DMA2CNT_H, 0x040000D2
.equ REG_DMA3SAD,   0x040000D4
.equ REG_DMA3DAD,   0x040000D8
.equ REG_DMA3CNT_L, 0x040000DC
.equ REG_DMA3CNT_H, 0x040000DE

@ Timers
.equ REG_TM0CNT_L,  0x04000100
.equ REG_TM0CNT_H,  0x04000102
.equ REG_TM1CNT_L,  0x04000104
.equ REG_TM1CNT_H,  0x04000106
.equ REG_TM2CNT_L,  0x04000108
.equ REG_TM2CNT_H,  0x0400010A
.equ REG_TM3CNT_L,  0x0400010C
.equ REG_TM3CNT_H,  0x0400010E

@ Serial and keypad
.equ REG_SIODATA32, 0x04000120
.equ REG_SIOMULTI2, 0x04000124
.equ REG_SIOCNT,    0x04000128
.equ REG_SIODATA8,  0x0400012A
.equ REG_KEYINPUT,  0x04000130
.equ REG_KEYCNT,    0x04000132
.equ REG_RCNT,      0x04000134

@ Interrupts, waitstates
.equ REG_IE,        0x04000200
.equ REG_IF,        0x04000202
.equ REG_WAITCNT,   0x04000204
.equ REG_IME,       0x04000208

@ Key bits (REG_KEYINPUT / key state words)
.equ KEY_A,         0x001
.equ KEY_B,         0x002
.equ KEY_SELECT,    0x004
.equ KEY_START,     0x008
.equ KEY_RIGHT,     0x010
.equ KEY_LEFT,      0x020
.equ KEY_UP,        0x040
.equ KEY_DOWN,      0x080
.equ KEY_R,         0x100
.equ KEY_L,         0x200

@ One BGR555 color from 5-bit components
.macro rgb r, g, b
    .hword (\r) | ((\g) << 5) | ((\b) << 10)
.endm

@ A frame of OBJ pieces drawn relative to an origin (DrawListBoxCursor, DrawSortOrderCursor):
@ the piece count (low nibble), then per piece the tile (added to the caller's base),
@ x and y (0..15), shape (0 square, 1 wide, 2 tall) and size, packed as the
@ attribute 0 / attribute 1 high bytes AddOamEntry takes
.macro obj_frame count
    .word \count
.endm
.macro obj_piece tile, x, y, shape, size
    .byte \tile, ((\y) << 4) | (\x)
    .hword ((\shape) << 14) | ((\size) << 6)
.endm

@ OAM attribute masks (as in src/include/gba/gba_bits.h)
.equ OBJ_ATTR1_X_MASK, 0x01FF
.equ OBJ_ATTR2_ID_MASK, 0x03FF
