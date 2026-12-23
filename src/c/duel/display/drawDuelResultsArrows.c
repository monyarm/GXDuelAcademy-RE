#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelEndScreen.h"

/* draws the arrows beside the results of a duel if they do not fit the window */
void DrawDuelResultsArrows(void) {
    s32 height = DuelEndScreen.height;

    if (DuelEndScreen.final ? height > 96 : height > 128) {
        ObjAnimeDraw(&DuelEndScreen.arrow, SCREEN_POSITION(1, 144), 0, 0);
        ObjAnimeDraw(&DuelEndScreen.arrow, SCREEN_POSITION(223, 144), 0, 0);
        ObjAnimeSetAnim(&DuelEndScreen.arrow, 0, 1);
    }
}
