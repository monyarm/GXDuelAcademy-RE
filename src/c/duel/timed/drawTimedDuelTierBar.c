#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* the bar of a tier */
void DrawTimedDuelTierBar(u16 x, u16 y, u16 tier) {
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[0], tier, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[0], x | y << 16, 0, 2);
}
