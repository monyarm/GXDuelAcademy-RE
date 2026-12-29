#include "global.h"
#include "game/action.h"

void StartCardPositionScreen(struct CardPosition *from, struct CardPosition *to);

void StartCardAnimation(struct CardPosition *position, enum CardAnimation animation) {
    DuelState.screen_state = DUEL_SCREEN_CARD_ANIMATION;
    DuelState.screen_param = animation;
    StartCardPositionScreen(position, NULL);
}
