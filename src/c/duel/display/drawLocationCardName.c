#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void F_080028F0(u32 token);
void F_080026DC(u32 card);

void DrawLocationCardName(u8 location) {
    u8 token_slot = LOCATION_SLOT(location) - 100;

    if (token_slot <= 26) F_080028F0(LOCATION_CARD(location).card);
    else F_080026DC(LOCATION_CARD(location).card);
}
