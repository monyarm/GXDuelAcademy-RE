#include "global.h"
#include "game/text.h"
#include "packs.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "structs/TextState.h"

void F_080D4CC8(u16 a0) {
    s32 v0;
    s32 v1;
    s32 v2;
    u16 v3;
    u16 *v4;
    s32 v5;
    s32 v6;
    u8 *p0;
    v0 = 0;
    if (a0 >= PACK_COUNT) {
        v1 = str_all_packs;
    } else {
        v1 = GetPackName(a0);
        if (a0 != PACK_DOROTHYS_GIFT) v0 = 1;
    }
    p0 = (u8 *)&TextState;
    p0[8] = 2 | p0[8];
    InitTextCanvas(32, 2);
    v2 = TEXT_OUTLINE | 15;
    DrawText(10, 2, v2, v1);
    DrawText(10, 2, 1, v1);
    if (v0 != 0) {
        v3 = GetTextWidth(str_comp);
        DrawText(204 - v3, 2, v2, str_comp);
        DrawText(204 - v3, 2, 1, str_comp);
    }
    CopyTextToBg((u32)&VRAM + 32960, 0);
    v4 = (u16 *)((u32)&CardListScreen + 2048);
    v5 = 6;
    v6 = 63;
    do {
        *v4 = v5;
        v5 = v5 + 1;
        v4 = v4 + 1;
        v6 = v6 - 1;
    } while (v6 >= 0);
}
