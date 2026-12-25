#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "game/text.h"

/* before a new game */
void DrawEraseDataWarning(void) {
    u16 *map = (u16 *)BG_MAP(26);
    u16 tile = 1;
    s32 row, i;
    u32 next;

    for (row = 0; row <= 31; row++) {
        for (i = 0; i <= 1; i++) *map++ = 0;
        for (; i <= 27; i++) *map++ = tile++;
        next = tile + 6;
        for (; i <= 31; i++) *map++ = 0;
        tile = next;
    }
    TextState.large = 1;
    InitTextCanvas(26, 32);
    TextState.wrap = 1;
    TextState.line_gap = 4;
    SELECT_FONT_GLYPHS();
    DrawText(104 - GetTextWidth(str_warning) / 2, 32, TEXT_OUTLINE | 0x20A, str_warning);
    DrawText(104 - GetTextWidth(str_warning) / 2, 32, 3, str_warning);
    DrawText(0, 48, TEXT_OUTLINE | 0x208, str_erase_data_warning);
    DrawText(0, 48, 7, str_erase_data_warning);
    CopyTextToObj(BG_TILE_ADDRESS(0, 1), 0);
}
