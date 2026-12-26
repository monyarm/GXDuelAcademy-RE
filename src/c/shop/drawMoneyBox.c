#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32 position, u32 attr, u16 tile);

/* slid in from the right by `shown` pixels */
void DrawMoneyBox(u16 shown) {
    u16 x = 240 - shown;
    u16 frame;
    u16 y = 128;

    if (x > 239) return;
    frame = (SysState.vblank_count >> 4) % 3u;
    switch (ShopState.slide) {
        case SHOP_WINDOW_HIDDEN:
            AddOamEntry(SCREEN_POSITION(x + 8, 139), OBJ_8x8, OBJ_TILE(frame + 184, 0, 1));
            break;
        case SHOP_WINDOW_SHOWN:
            AddFlippedOamEntry(SCREEN_POSITION(x + 11, 139), OBJ_8x8, OBJ_TILE(frame + 184, 0, 1));
            break;
    }
    AddOamEntry(POSITION(x, y), OBJ_64x32, 128);
    x += 64;
    if (x > 239) return;
    AddOamEntry(POSITION(x, y), OBJ_16x32, 136);
    x += 16;
    if (x > 239) return;
    AddOamEntry(POSITION(x, y), OBJ_64x32, 138);
}
