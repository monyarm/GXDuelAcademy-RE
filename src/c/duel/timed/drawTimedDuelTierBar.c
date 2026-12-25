#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

void DrawTimedDuelTierBar(u16 x, u16 y, u16 tier) {
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[0], tier, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[0], POSITION(x, y), 0, 2);
}
