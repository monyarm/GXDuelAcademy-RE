#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* the cursor on a tier */
void DrawTimedDuelTierCursor(u16 tier) {
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], 0, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], (tier * 3 + 3) << 19, 0, 2);
}
