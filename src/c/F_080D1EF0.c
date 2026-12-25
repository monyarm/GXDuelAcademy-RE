#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void AddFlippedOamEntry(u32, u32, u16, u32);

void F_080D1EF0(void) {
    u16 frame = (SysState.vblank_count >> 4) % 3u;

    switch (ShopState.slide) {
        case 0:
            AddOamEntry(SCREEN_POSITION(224, 139), OBJ_8x8, frame + 18);
            break;
        case 2:
            AddFlippedOamEntry(0x8B006B, OBJ_8x8, frame + 18, 0x1000);
            break;
    }
}
