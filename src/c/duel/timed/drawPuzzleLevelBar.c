#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* 7 and 8 have their own, so do those above */
void DrawPuzzleLevelBar(u16 x, u16 y, u16 level) {
    s32 anim = 0;

    if (level > 8) anim = 4;
    else if (level > 6) anim = 1;
    ObjAnimeSetAnim(&TimedDuelScreen.objects[PUZZLE_BAR], anim, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[PUZZLE_BAR], SCREEN_POSITION(x, y), 0, 2);
}
