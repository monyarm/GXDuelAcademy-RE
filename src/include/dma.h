#ifndef GBA_DMA_H
#define GBA_DMA_H

/* Included by gba.h; needs only the REG_DMAxSAD names and the DMACNT_ bits. */

/* DMA helpers (ours).  DmaSet writes source, destination and control through one
   base pointer and reads the control word back once, the SDK-style sequence the
   game's code compiles from (proved on F_080E1D84 with tools/lift.py --diff).
   `n` is a literal channel number 0..3; `cnt` is the whole control word.
   Plain brace blocks, not do { } while (0): under old_agbcc the do/while wrapper
   changed F_080E1D84's register allocation (tested), the braces match.  So
   `if (c) DmaSet(...); else ...` does not compile: brace the if body. */
#define DMA_REGS(n) (&REG_DMA##n##SAD)
#define DmaSet(n, src, dst, cnt)  \
    {                             \
        vu32 *dma_ = DMA_REGS(n); \
        dma_[0] = (u32)(src);     \
        dma_[1] = (u32)(dst);     \
        dma_[2] = (u32)(cnt);     \
        dma_[2];                  \
    }
#define DmaWait(n)                       \
    {                                    \
        vu32 *dma_ = DMA_REGS(n);        \
        while (dma_[2] & DMACNT_ENABLE); \
    }
#define DmaStop(n)                                                                                \
    {                                                                                             \
        vu16 *cnt_ = (vu16 *)&DMA_REGS(n)[2];                                                     \
        cnt_[1] &= ~((DMACNT_AT_SPECIAL | DMACNT_GAMEPAK | DMACNT_REPEAT | DMACNT_ENABLE) >> 16); \
        cnt_[1];                                                                                  \
    }
#define DmaCopy16(n, src, dst, size) DmaSet(n, src, dst, DMACNT_ENABLE | DMACNT_16 | ((size) / 2))
#define DmaCopy32(n, src, dst, size) DmaSet(n, src, dst, DMACNT_ENABLE | DMACNT_32 | ((size) / 4))
/* Fill: the value goes through a volatile local, the source stays fixed. */
#define DmaFill16(n, value, dst, size)                                                       \
    {                                                                                        \
        vu16 fill_ = (value);                                                                \
        DmaSet(n, &fill_, dst, DMACNT_ENABLE | DMACNT_SRC_FIXED | DMACNT_16 | ((size) / 2)); \
    }
#define DmaFill32(n, value, dst, size)                                                       \
    {                                                                                        \
        vu32 fill_ = (value);                                                                \
        DmaSet(n, &fill_, dst, DMACNT_ENABLE | DMACNT_SRC_FIXED | DMACNT_32 | ((size) / 4)); \
    }

#endif
