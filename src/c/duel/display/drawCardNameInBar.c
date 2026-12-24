#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "game/name_bar.h"

/* a card's name for the bar at the bottom of the field */
void DrawCardNameInBar(u16 player, u16 card) {
    const u8 *name = CardName(card);
    s32 length = StringLength(name);

    InitTextCanvas(28, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DRAW_NAME_IN_BAR(name, length, player);
}
