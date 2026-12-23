#include "global.h"
#include "game/action.h"

void F_0800A334(struct CardPosition *from, struct CardPosition *to);

void F_0800A3E0(struct CardPosition *position, u32 param) {
    DuelState.screen_state = DUEL_SCREEN_UNK_5;
    DuelState.screen_param = param;
    F_0800A334(position, NULL);
}
