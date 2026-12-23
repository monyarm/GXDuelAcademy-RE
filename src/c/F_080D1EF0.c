#include "global.h"
#include "game/gfx.h"
#include "structs/ShopState.h"
#include "structs/SysState.h"

void F_080E347C(u32, u32, u16, u32);

void F_080D1EF0(void) {
    u16 frame = (SysState.vblank_count >> 4) % 3u;

    switch (ShopState.slide) {
        case 0:
            AddOamEntry(0x8B00E0, 0, frame + 18);
            break;
        case 2:
            F_080E347C(0x8B006B, 0, frame + 18, 0x1000);
            break;
    }
}
