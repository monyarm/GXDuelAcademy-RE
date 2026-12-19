#ifndef GAME_BG_H
#define GAME_BG_H

/* A screen map in the first BG map block (VRAM + 0): cleared, then rows 5..10 hold tiles
   0x10..0xCF and rows 3..4 tiles 0xD0..0x10F, in order (F_080E70B8 and F_080E769C, two copies
   of the same code). */
#define DEFINE_LINEAR_TILE_MAP(name)  \
    void name(void) {                 \
        u16 *p;                       \
        u16 v;                        \
        s32 n;                        \
                                      \
        FastClearMemory(VRAM, 0x800); \
        p = (u16 *)(VRAM + 0x140);    \
        v = 0x10;                     \
        n = 0xBF;                     \
        do {                          \
            u16 t = v;                \
            v = t + 1;                \
            *p = t;                   \
            p++;                      \
            n--;                      \
        } while (n >= 0);             \
        p = (u16 *)(VRAM + 0xC0);     \
        v = 0xD0;                     \
        n = 0x3F;                     \
        do {                          \
            u16 t = v;                \
            v = t + 1;                \
            *p = t;                   \
            p++;                      \
            n--;                      \
        } while (n >= 0);             \
    }

#endif
