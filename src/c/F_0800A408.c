#include "global.h"
#include "game/action.h"

void StartCardPositionScreen(struct CardPosition *from, struct CardPosition *to);

void F_0800A408(u32 card, struct CardPosition *position) {
    DuelState.screen_state = DUEL_SCREEN_UNK_7;
    DuelState.screen_card = card;
    StartCardPositionScreen(NULL, position);
}
