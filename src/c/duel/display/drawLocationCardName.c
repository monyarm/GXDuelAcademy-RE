#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void DrawTokenName(u32 token);
void DrawCardName(u32 card);

void DrawLocationCardName(u8 location) {
    u8 token_slot = LOCATION_SLOT(location) - 100;

    if (token_slot <= 26) DrawTokenName(LOCATION_CARD(location).card);
    else DrawCardName(LOCATION_CARD(location).card);
}
