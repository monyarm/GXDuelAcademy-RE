#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32, u32, u16, u32);

void DrawBasketWindowArrow(void) {
    u16 frame = (SysState.vblank_count >> 4) % 3u;

    switch (ShopState.slide) {
        case SHOP_WINDOW_HIDDEN:
            AddOamEntry(SCREEN_POSITION(224, 139), OBJ_8x8, frame + 18);
            break;
        case SHOP_WINDOW_SHOWN:
            AddFlippedOamEntry(SCREEN_POSITION(107, 139), OBJ_8x8, frame + 18, 0x1000);
            break;
    }
}
