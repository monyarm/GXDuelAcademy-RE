#include "global.h"
#include "game/duel.h"

void ReturnCardToDeck(u32 player, u32 location, u16 to_top, u16 source) {
    CleanupCardActions();
    SendCardToGraveyard(location,
                        (to_top ? CARD_DESTINATION_DECK_TOP : CARD_DESTINATION_DECK_BOTTOM) |
                            CARD_MOVE_BY(player & 1),
                        source);
    ProcessCardActions();
}
