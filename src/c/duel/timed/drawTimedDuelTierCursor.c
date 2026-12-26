#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

void DrawTimedDuelTierCursor(u16 tier) {
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], 0, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], POSITION(0, (tier * 3 + 3) * 8), 0, 2);
}
