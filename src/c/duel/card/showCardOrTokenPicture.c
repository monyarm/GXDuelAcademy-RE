#include "global.h"
#include "game/duel.h"
#include "structs/Duelist.h"

void DrawTokenPicture(u32, u16, u16 token, u16, u16);
void ShowCardPicture(u32, u16, u16 card, u16, u16);

void ShowCardOrTokenPicture(u32 a, u16 b, u8 location, u16 c, u16 d) {
    u32 card = LOCATION_CARD(location).card;
    u8 token_slot = LOCATION_SLOT(location) - 100;

    if (token_slot <= 26) DrawTokenPicture(a, b, card, c, d);
    else ShowCardPicture(a, b, card, c, d);
}
