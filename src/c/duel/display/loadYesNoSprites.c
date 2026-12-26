#include "global.h"
#include "structs/TextState.h"
#include "game/duel_setup.h"
#include "game/text.h"
#include "strings/system_string.h"

void LoadYesNoSprites(void) {
    s32 x;
    TextState.ascii = 0;
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvas(16, 2);
    x = 60 - GetTextWidth(str_yes) / 2;
    DrawText(x, 2, TEXT_OUTLINE | 1, str_yes);
    DrawText(x, 2, 15, str_yes);
    CopyTextToObj(OBJ_TILE_ADDRESS(YES_TILE), 0);
    InitTextCanvas(16, 2);
    x = 60 - GetTextWidth(str_no) / 2;
    DrawText(x, 2, TEXT_OUTLINE | 1, str_no);
    DrawText(x, 2, 15, str_no);
    CopyTextToObj(OBJ_TILE_ADDRESS(NO_TILE), 0);
}
