#include "global.h"
#include "structs/DuelState.h"

void DrawChainBanner(u32 height);
void DrawChainLine(s32 line, s32 height);

void DrawChainLines(void) {
    s32 count = DuelState.chain->length;
    s32 i;

    if (DuelState.chain->length > 3u) count = 3;
    DrawChainBanner(DuelState.chain_line_height);
    for (i = 0; i < count; i++) DrawChainLine(i, DuelState.chain_line_height);
}
