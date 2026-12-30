#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

u16 CountPuzzlesInLevel(u16 level);

/* "12/20" */
void DrawPuzzlesSolved(u16 x, u16 y, u16 level) {
    u16 count = TimedDuelScreen.solved[level];

    if (count > 9) {
        ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_DIGITS], count / 10u + 3, 0);
        ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_DIGITS], POSITION(x, y), 0, 1);
    }
    ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_DIGITS], count % 10u + 3, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_DIGITS], POSITION(x + 8, y), 0, 1);
    ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_DIGITS], 2, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_DIGITS], POSITION(x + 16, y), 0, 1);
    count = CountPuzzlesInLevel(level);
    if (count > 9) {
        ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_DIGITS], count / 10u + 3, 0);
        ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_DIGITS], POSITION(x + 24, y), 0, 1);
    }
    ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_DIGITS], count % 10u + 3, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_DIGITS], POSITION(x + 32, y), 0, 1);
}
