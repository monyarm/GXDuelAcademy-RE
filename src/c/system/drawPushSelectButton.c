#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/debug_strings.h"

s32 DrawTitleText(u32 x, u32 y, u16 color, const void *text);

void DrawPushSelectButton(void) {
    InitTextCanvas(32, 2);
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    TextState.ascii = 1;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawTitleText(80, 1, 21, str_push_select_button);
    CopyTextToBg(BG_TILE_ADDRESS(1, 0xD0), 12);
}
