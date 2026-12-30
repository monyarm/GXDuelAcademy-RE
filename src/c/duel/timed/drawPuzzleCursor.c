#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* 4 puzzles to a row */
void DrawPuzzleCursor(u16 puzzle) {
    u32 column = puzzle & 3;
    u32 row = puzzle / 4;

    ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_DIGITS], 1, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_DIGITS], POSITION((column * 7 + 1) * 8, (row * 3 + 6) * 8),
                 0, 2);
}
