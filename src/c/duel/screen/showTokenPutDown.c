#include "global.h"
#include "game/action.h"

void StartCardPositionScreen(struct CardPosition *from, struct CardPosition *to);

void ShowTokenPutDown(u32 card, struct CardPosition *position) {
    DuelState.screen_state = DUEL_SCREEN_PUT_TOKEN;
    DuelState.screen_card = card;
    StartCardPositionScreen(NULL, position);
}
