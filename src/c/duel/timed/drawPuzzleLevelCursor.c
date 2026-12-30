#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

void DrawPuzzleLevelCursor(u16 row) {
    ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_DIGITS], 0, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_DIGITS], POSITION(0, (row * 3 + 3) * 8), 0, 2);
}
