#ifndef GBA_H
#define GBA_H

/* The hardware names of src/asm/gba.inc (GBATEK, same addresses) as constant-address
   macros, the way GBA C code spells them: the compiler then folds neighbouring
   registers into one base (`base + 2`), as the original code does.  Register addresses
   are hardware facts (GBATEK "GBA I/O Map").  The bit and field names of the registers
   are in gba_bits.h (libtonc's, renamed to these register names); DMA helpers in dma.h. */

typedef volatile unsigned char vu8;
typedef volatile unsigned short vu16;
typedef volatile unsigned int vu32;

#include "gba_bits.h"

#define EWRAM (*(u8(*)[])0x02000000)
#define IWRAM (*(u8(*)[])0x03000000)

#define PLTT     (*(u8(*)[0x200])0x05000000)
#define OBJ_PLTT (*(u8(*)[0x200])0x05000200)
#define VRAM     (*(u8(*)[0x18000])0x06000000)
#define OBJ_VRAM (*(u8(*)[0x8000])0x06010000)
#define OAM      (*(u8(*)[0x400])0x07000000)
#define SRAM     (*(u8(*)[])0x0E000000)
/* in the cartridge header: the four letters as two halfwords */
#define CARTRIDGE_GAME_CODE ((const u16 *)0x080000AC)
#define INTR_VECTOR         (*(vu32 *)0x03007FFC)
#define REG_DISPCNT         (*(vu16 *)0x04000000)
#define REG_DISPSTAT        (*(vu16 *)0x04000004)
#define REG_VCOUNT          (*(vu16 *)0x04000006)
#define REG_BG0CNT          (*(vu16 *)0x04000008)
#define REG_BG1CNT          (*(vu16 *)0x0400000A)
#define REG_BG2CNT          (*(vu16 *)0x0400000C)
#define REG_BG3CNT          (*(vu16 *)0x0400000E)
#define REG_BG0HOFS         (*(vu16 *)0x04000010)
#define REG_BG0VOFS         (*(vu16 *)0x04000012)
#define REG_BG1HOFS         (*(vu16 *)0x04000014)
#define REG_BG1VOFS         (*(vu16 *)0x04000016)
#define REG_BG2HOFS         (*(vu16 *)0x04000018)
#define REG_BG2VOFS         (*(vu16 *)0x0400001A)
#define REG_BG3HOFS         (*(vu16 *)0x0400001C)
#define REG_BG3VOFS         (*(vu16 *)0x0400001E)
#define REG_BG2PA           (*(vu16 *)0x04000020)
#define REG_BG2PB           (*(vu16 *)0x04000022)
#define REG_BG2PC           (*(vu16 *)0x04000024)
#define REG_BG2PD           (*(vu16 *)0x04000026)
#define REG_BG2X            (*(vu32 *)0x04000028)
#define REG_BG2Y            (*(vu32 *)0x0400002C)
#define REG_BG3PA           (*(vu16 *)0x04000030)
#define REG_BG3PB           (*(vu16 *)0x04000032)
#define REG_BG3PC           (*(vu16 *)0x04000034)
#define REG_BG3PD           (*(vu16 *)0x04000036)
#define REG_BG3X            (*(vu32 *)0x04000038)
#define REG_BG3Y            (*(vu32 *)0x0400003C)
#define REG_WIN0H           (*(vu16 *)0x04000040)
#define REG_WIN1H           (*(vu16 *)0x04000042)
#define REG_WIN0V           (*(vu16 *)0x04000044)
#define REG_WIN1V           (*(vu16 *)0x04000046)
#define REG_WININ           (*(vu16 *)0x04000048)
#define REG_WINOUT          (*(vu16 *)0x0400004A)
#define REG_MOSAIC          (*(vu16 *)0x0400004C)
#define REG_BLDCNT          (*(vu16 *)0x04000050)
#define REG_BLDALPHA        (*(vu16 *)0x04000052)
#define REG_BLDY            (*(vu16 *)0x04000054)
#define REG_SOUND1CNT_L     (*(vu16 *)0x04000060)
#define REG_SOUND1CNT_H     (*(vu16 *)0x04000062)
#define REG_SOUND1CNT_X     (*(vu16 *)0x04000064)
#define REG_SOUND2CNT_L     (*(vu16 *)0x04000068)
#define REG_SOUND2CNT_H     (*(vu16 *)0x0400006C)
#define REG_SOUND3CNT_L     (*(vu16 *)0x04000070)
#define REG_SOUND3CNT_H     (*(vu16 *)0x04000072)
#define REG_SOUND3CNT_X     (*(vu16 *)0x04000074)
#define REG_SOUND4CNT_L     (*(vu16 *)0x04000078)
#define REG_SOUND4CNT_H     (*(vu16 *)0x0400007C)
#define REG_SOUNDCNT_L      (*(vu16 *)0x04000080)
#define REG_SOUNDCNT_H      (*(vu16 *)0x04000082)
#define REG_SOUNDCNT_X      (*(vu16 *)0x04000084)
#define REG_SOUNDBIAS       (*(vu16 *)0x04000088)
#define REG_WAVE_RAM        (*(vu16 *)0x04000090) /* 16 bytes, 0x04000090..0x0400009F */
#define REG_WAVE_RAM0       (*(vu32 *)0x04000090)
#define REG_WAVE_RAM1       (*(vu32 *)0x04000094)
#define REG_WAVE_RAM2       (*(vu32 *)0x04000098)
#define REG_WAVE_RAM3       (*(vu32 *)0x0400009C)
#define REG_FIFO_A          (*(vu32 *)0x040000A0)
#define REG_FIFO_B          (*(vu32 *)0x040000A4)
#define REG_DMA0SAD         (*(vu32 *)0x040000B0)
#define REG_DMA0DAD         (*(vu32 *)0x040000B4)
#define REG_DMA0CNT         (*(vu32 *)0x040000B8) /* CNT_L | CNT_H << 16 */
#define REG_DMA0CNT_L       (*(vu16 *)0x040000B8)
#define REG_DMA0CNT_H       (*(vu16 *)0x040000BA)
#define REG_DMA1SAD         (*(vu32 *)0x040000BC)
#define REG_DMA1DAD         (*(vu32 *)0x040000C0)
#define REG_DMA1CNT         (*(vu32 *)0x040000C4) /* CNT_L | CNT_H << 16 */
#define REG_DMA1CNT_L       (*(vu16 *)0x040000C4)
#define REG_DMA1CNT_H       (*(vu16 *)0x040000C6)
#define REG_DMA2SAD         (*(vu32 *)0x040000C8)
#define REG_DMA2DAD         (*(vu32 *)0x040000CC)
#define REG_DMA2CNT         (*(vu32 *)0x040000D0) /* CNT_L | CNT_H << 16 */
#define REG_DMA2CNT_L       (*(vu16 *)0x040000D0)
#define REG_DMA2CNT_H       (*(vu16 *)0x040000D2)
#define REG_DMA3SAD         (*(vu32 *)0x040000D4)
#define REG_DMA3DAD         (*(vu32 *)0x040000D8)
#define REG_DMA3CNT         (*(vu32 *)0x040000DC) /* CNT_L | CNT_H << 16 */
#define REG_DMA3CNT_L       (*(vu16 *)0x040000DC)
#define REG_DMA3CNT_H       (*(vu16 *)0x040000DE)

#define REG_TM0CNT_L  (*(vu16 *)0x04000100)
#define REG_TM0CNT_H  (*(vu16 *)0x04000102)
#define REG_TM1CNT_L  (*(vu16 *)0x04000104)
#define REG_TM1CNT_H  (*(vu16 *)0x04000106)
#define REG_TM2CNT_L  (*(vu16 *)0x04000108)
#define REG_TM2CNT_H  (*(vu16 *)0x0400010A)
#define REG_TM3CNT_L  (*(vu16 *)0x0400010C)
#define REG_TM3CNT_H  (*(vu16 *)0x0400010E)
#define REG_SIODATA32 (*(vu32 *)0x04000120)
#define REG_SIOMULTI2 (*(vu16 *)0x04000124)
#define REG_SIOCNT    (*(vu16 *)0x04000128)
#define REG_SIODATA8  (*(vu16 *)0x0400012A)
#define REG_KEYINPUT  (*(vu16 *)0x04000130)
#define REG_KEYCNT    (*(vu16 *)0x04000132)
#define REG_RCNT      (*(vu16 *)0x04000134)
#define REG_IE        (*(vu16 *)0x04000200)
#define REG_IF        (*(vu16 *)0x04000202)
#define REG_WAITCNT   (*(vu16 *)0x04000204)
#define REG_IME       (*(vu16 *)0x04000208)

/* a color of the palette, 0..31 each */
#define RGB(r, g, b) ((r) | (g) << 5 | (b) << 10)

#include "dma.h"

#endif
