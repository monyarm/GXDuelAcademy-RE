#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

void DrawPuzzleLevelCursor(u16 row) {
    ObjAnimeSetAnim(&TimedDuelScreen.objects[1], 0, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[1], (row * 3 + 3) << 19, 0, 2);
}
