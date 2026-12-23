#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

u16 CountPuzzlesInLevel(u16 level);

/* draws how many puzzles of a level are solved and how many it has: "12/20" */
void DrawPuzzlesSolved(u16 x, u16 y, u16 level) {
    u16 count = TimedDuelScreen.solved[level];

    if (count > 9) {
        ObjAnimeSetAnim(&TimedDuelScreen.objects[1], count / 10u + 3, 0);
        ObjAnimeDraw(&TimedDuelScreen.objects[1], x | y << 16, 0, 1);
    }
    ObjAnimeSetAnim(&TimedDuelScreen.objects[1], count % 10u + 3, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[1], (x + 8) | y << 16, 0, 1);
    ObjAnimeSetAnim(&TimedDuelScreen.objects[1], 2, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[1], (x + 16) | y << 16, 0, 1);
    count = CountPuzzlesInLevel(level);
    if (count > 9) {
        ObjAnimeSetAnim(&TimedDuelScreen.objects[1], count / 10u + 3, 0);
        ObjAnimeDraw(&TimedDuelScreen.objects[1], (x + 24) | y << 16, 0, 1);
    }
    ObjAnimeSetAnim(&TimedDuelScreen.objects[1], count % 10u + 3, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[1], (x + 32) | y << 16, 0, 1);
}
