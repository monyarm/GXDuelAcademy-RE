#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* the cursor on a puzzle of the level, 4 to a row */
void DrawPuzzleCursor(u16 puzzle) {
    u32 column = puzzle & 3;
    u32 row = puzzle >> 2;

    ObjAnimeSetAnim(&TimedDuelScreen.objects[1], 1, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[1], (column * 7 + 1) << 3 | (row * 3 + 6) << 19, 0, 2);
}
