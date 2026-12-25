#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* with " / 20" after it */
void DrawTimedDuelsWon(u16 x, u16 y, u16 tier) {
    u16 won = TIMED_DUEL_SELECT->won[tier];

    if (won > 9) {
        ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], won / 10u + 3, 0);
        ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], POSITION(x, y), 0, 1);
    }
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], won % 10u + 3, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], POSITION(x + 8, y), 0, 1);
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], 2, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], POSITION(x + 16, y), 0, 1);
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], 5, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], POSITION(x + 24, y), 0, 1);
    ObjAnimeSetAnim(&TIMED_DUEL_SELECT->objects[1], 3, 0);
    ObjAnimeDraw(&TIMED_DUEL_SELECT->objects[1], POSITION(x + 32, y), 0, 1);
}
