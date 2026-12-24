#include "global.h"
#include "structs/SysState.h"

void CopyWords64(void *dst, const void *src, u32 size);

/* the other picture of the attack in place of the one shown; BG3 is on for the first */
u32 SwapExodiaPicture(u32 a0, u16 tile, const void *src, u8 char_block, u8 screen_block) {
    u8 *tiles = (u8 *)&VRAM + (char_block & 3) * 0x4000;
    void *dst = tiles + tile * 32;

    SysState.vblank_flags &= ~1;
    while (!(SysState.vblank_flags & 1));
    if (screen_block == 27) REG_DISPCNT |= DISPCNT_BG3;
    else REG_DISPCNT &= ~DISPCNT_BG3;
    CopyWords64(dst, src, 0xB900);
    return 0;
}
