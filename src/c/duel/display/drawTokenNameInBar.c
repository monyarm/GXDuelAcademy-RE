#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "game/name_bar.h"

const char *GetTokenName(u16);
const char *GetTokenNameKana(u16);

/* a Token's name for the bar at the bottom of the field */
void DrawTokenNameInBar(u16 player, u16 token) {
    const u8 *name = GetTokenName(token);
    s32 length = StringLength(name);

    if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES) name = GetTokenNameKana(token);
    InitTextCanvas(28, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DRAW_NAME_IN_BAR(name, length, player);
}
