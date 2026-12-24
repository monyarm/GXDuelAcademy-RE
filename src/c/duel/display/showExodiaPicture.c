#include "global.h"
#include "structs/SysState.h"

void CopyWords64(void *dst, const void *src, u32 size);

/* shows a picture of 37x20 tiles on BG3, whose map is two screens wide */
u32 ShowExodiaPicture(u32 a0, u32 a1, u16 tile, const void *src, u8 char_block, u8 screen_block) {
    u8 *tiles = (u8 *)&VRAM + (char_block & 3) * 0x4000;
    u16 *map = (u16 *)((u8 *)&VRAM + (screen_block & 31) * 0x800);
    void *dst = tiles + tile * 32;
    u16 number = 1;
    s32 row, column;

    for (row = 0; row < 20; row++) {
        for (column = 0; column < 37; column++) {
            if (column > 31) map[column + 0x3E0] = number++;
            else map[column] = number++;
        }
        map += 32;
    }
    SysState.vblank_flags &= ~1;
    while (!(SysState.vblank_flags & 1));
    REG_DISPCNT ^= DISPCNT_BG3;
    CopyWords64(dst, src, 0xB900);
    return 0;
}
