#include "global.h"
#include "structs/CardStats.h"
#include "structs/TextState.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/Duelist.h"
#include "game/text.h"
void DrawCardNameOnObjCanvas(u8 location) {
    u32 colors;

    InitTextCanvas8bpp(14, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawLocationCardName(location);
    colors = CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(location).card]) ? 0xC0C : 0xF0F;
    CopyTextToObj(OBJ_TILE_ADDRESS(0x1E2), colors);
}
