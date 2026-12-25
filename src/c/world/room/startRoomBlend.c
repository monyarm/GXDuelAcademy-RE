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
    if (kind == 1) REG_BLDALPHA = BLDALPHA_BUILD(0, BLEND_FULL);
    else REG_BLDALPHA = BLDALPHA_BUILD(BLEND_FULL, 0);
    REG_BLDCNT =
        BLDCNT_STD | BLDCNT_TOP(BLDCNT_BG3) | BLDCNT_BOT(BLDCNT_BG0 | BLDCNT_BG1 | BLDCNT_BG2 | BLDCNT_OBJ);
    SET_BG_PRIORITY(REG_BG0CNT, 1);
    SET_BG_PRIORITY(REG_BG1CNT, 2);
    SET_BG_PRIORITY(REG_BG2CNT, 3);
    SET_BG_PRIORITY(REG_BG3CNT, 0);
    for (i = 0; i < 8; i++) RoomState.counters[i] = 0;
}
