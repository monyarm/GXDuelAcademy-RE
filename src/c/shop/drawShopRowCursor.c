#include "global.h"
#include "game/gfx.h"
#include "structs/SysState.h"

void DrawShopRowCursor(u16 row) {
    u16 frame = (u16)(SysState.vblank_count >> 3) % 3u;

    AddOamEntry(((row << 20) + 0x770000) | 12, OBJ_16x16, (u16)(frame * 2 + 70 | 0x3000));
}
