#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* draws how many puzzles of a level are solved, with " / 20" after it */
void DrawSolvedPuzzleCount(u16 x, u16 y, u16 level) {
    u16 solved = TimedDuelScreen.solved[level];

    if (solved > 9) {
        ObjAnimeSetAnim(&TimedDuelScreen.objects[0], solved / 10u + 3, 0);
        ObjAnimeDraw(&TimedDuelScreen.objects[0], x | y << 16, 0, 1);
    }
    ObjAnimeSetAnim(&TimedDuelScreen.objects[0], solved % 10u + 3, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[0], (x + 8) | y << 16, 0, 1);
    ObjAnimeSetAnim(&TimedDuelScreen.objects[0], 2, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[0], (x + 16) | y << 16, 0, 1);
    ObjAnimeSetAnim(&TimedDuelScreen.objects[0], 5, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[0], (x + 24) | y << 16, 0, 1);
    ObjAnimeSetAnim(&TimedDuelScreen.objects[0], 3, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[0], (x + 32) | y << 16, 0, 1);
}
