#include "global.h"
#include "game/text.h"
#include "packs.h"
#include "strings/system_string.h"
#include "structs/CardListScreen.h"
#include "structs/TextState.h"

void DrawPackListTitle(u16 pack) {
    s32 has_completion = 0;
    s32 name;
    s32 i;
    u16 *cell;
    s32 tile;

    if (pack >= PACK_COUNT) {
        name = str_all_packs;
    } else {
        name = GetPackName(pack);
        if (pack != PACK_DOROTHYS_GIFT) has_completion = 1;
    }
    TextState.large = 1;
    InitTextCanvas(32, 2);
    DrawText(10, 2, TEXT_OUTLINE | 15, name);
    DrawText(10, 2, 1, name);
    if (has_completion) {
        u32 width = (u16)GetTextWidth(str_comp);

        DrawText(204 - width, 2, TEXT_OUTLINE | 15, str_comp);
        DrawText(204 - width, 2, 1, str_comp);
    }
    CopyTextToBg(BG_TILE_ADDRESS(2, 6), 0);
    cell = CardListScreen.bg_maps[1][0];
    tile = 6;
    for (i = 0; i < 64; i++) *cell++ = tile++;
}
