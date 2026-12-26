#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* 4 duels to a row */
void DrawTimedDuelCursor(u16 duel) {
    u32 column = duel & 3;
    u32 row = duel / 4;

    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], 1, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], POSITION((column * 7 + 1) * 8, (row * 3 + 5) * 8), 0, 2);
}
