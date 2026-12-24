#include "global.h"
#include "game/action.h"

void StartCardPositionScreen(struct CardPosition *from, struct CardPosition *to);

void ShowCardMove(u32 card, struct CardPosition *from, struct CardPosition *to) {
    DuelState.screen_state = DUEL_SCREEN_CARD_MOVE;
    DuelState.screen_card = card;
    StartCardPositionScreen(from, to);
}
