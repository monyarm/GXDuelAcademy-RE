#include "global.h"
#include "structs/RoomState.h"

#define SET_BG_PRIORITY(bg, priority) \
    bg &= 0xFFFC;                     \
    bg |= priority

/* starts a blend of `frames` frames, background 3 fading in (kind 1) or out */
void StartRoomBlend(u16 kind, u32 frames) {
    u32 i;

    if (frames == 0) frames = 1;
    RoomState.wait_frames = frames;
    if (kind == 1) REG_BLDALPHA = 0x1000;
    else REG_BLDALPHA = 16;
    REG_BLDCNT = 0x1748;
    SET_BG_PRIORITY(REG_BG0CNT, 1);
    SET_BG_PRIORITY(REG_BG1CNT, 2);
    SET_BG_PRIORITY(REG_BG2CNT, 3);
    SET_BG_PRIORITY(REG_BG3CNT, 0);
    for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
}
