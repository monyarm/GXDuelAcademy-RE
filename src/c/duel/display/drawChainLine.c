#include "global.h"
#include "structs/ChainBanner.h"
#include "structs/DuelState.h"
#include "game/field.h"
#include "game/gfx.h"

/* draws a line of the chain: the frame of its card and the name */
void DrawChainLine(s32 line, s32 height) {
    s32 first = 0;
    s32 i;
    u8 frame;

    if (DuelState.chain->length > 3) first = DuelState.chain->length - 3;
    frame = GetCardFrame(DuelState.chain->links[first + line].location);
    AddOamEntry((height * (line * 2 + 3) + 480) << 16, OBJ_32x32,
                frame != CARD_FRAME_TOKEN ? ((frame & 15) + 1) << 12 | 0x15C : 0x15C);
    for (i = 0; i < 7; i++)
        AddOamEntry((i * 32 + 32) | (height * (line * 2 + 3) + 480) << 16, OBJ_32x32,
                    (u16)(line * 128 + (i * 4 + 0x240)) | 0x7000);
}
