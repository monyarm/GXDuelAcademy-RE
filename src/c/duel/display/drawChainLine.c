#include "global.h"
#include "structs/ChainBanner.h"
#include "structs/DuelState.h"
#include "game/field.h"
#include "game/gfx.h"

/* the frame of its card and the name */
void DrawChainLine(s32 line, s32 height) {
    s32 first = 0;
    s32 i;
    u8 frame;

    if (DuelState.chain->length > 3) first = DuelState.chain->length - 3;
    frame = GetCardFrame(DuelState.chain->links[first + line].location);
    AddOamEntry(SCREEN_POSITION(0, (height * (line * 2 + 3) + 480)), OBJ_32x32,
                OBJ_TILE(0x15C, 0, FRAME_OBJ_PALETTE(frame)));
    for (i = 0; i < 7; i++)
        AddOamEntry(POSITION(i * 32 + 32, height * (line * 2 + 3) + 480), OBJ_32x32,
                    OBJ_TILE((u16)(line * 128 + (i * 4 + 0x240)), 0, 7));
}
