#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void F_080E347C(u32 position, u32 attr, u16 tile);

/* draws the box with the player's money, slid in from the right by `shown` pixels */
void DrawMoneyBox(u16 shown) {
    u16 x = 240 - shown;
    u16 frame;
    u16 y = 128;

    if (x > 239) return;
    frame = (SysState.vblank_count >> 4) % 3u;
    switch (ShopState.slide) {
        case 0:
            AddOamEntry(SCREEN_POSITION(x + 8, 139), OBJ_8x8, (frame + 184) | 0x1000);
            break;
        case 2:
            F_080E347C(SCREEN_POSITION(x + 11, 139), 0, (frame + 184) | 0x1000);
            break;
    }
    AddOamEntry(x | y << 16, OBJ_64x32, 128);
    x += 64;
    if (x > 239) return;
    AddOamEntry(x | y << 16, OBJ_16x32, 136);
    x += 16;
    if (x > 239) return;
    AddOamEntry(x | y << 16, OBJ_64x32, 138);
}
