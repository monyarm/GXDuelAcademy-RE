#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* the cursor on a duel of the tier, 4 to a row */
void DrawTimedDuelCursor(u16 duel) {
    u32 column = duel & 3;
    u32 row = duel >> 2;

    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], 1, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], (column * 7 + 1) << 3 | (row * 3 + 5) << 19, 0, 2);
}
