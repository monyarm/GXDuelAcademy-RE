#include "global.h"
#include "game/objanime.h"
#include "structs/TimedDuelScreen.h"

/* the bar of a puzzle level: 7 and 8 have their own, so do those above */
void DrawPuzzleLevelBar(u16 x, u16 y, u16 level) {
    s32 anim = 0;

    if (level > 8) anim = 4;
    else if (level > 6) anim = 1;
    ObjAnimeSetAnim(&TimedDuelScreen.objects[0], anim, 0);
    ObjAnimeDraw(&TimedDuelScreen.objects[0], y << 16 | x, 0, 2);
}
