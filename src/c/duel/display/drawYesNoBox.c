#include "global.h"
#include "game/duel_setup.h"

/* the bar at the bottom with Yes and No, the chosen one in its own colors */
void DrawYesNoBox(s32 y) {
    s32 i;

    ObjAnimeSetAnim(SETUP_BOX, 3, 1);
    ObjAnimeDraw(SETUP_BOX, SCREEN_POSITION(0, y + 128), 0, 2);
    for (i = 0; i < 4; i++) {
        AddOamEntry(POSITION(i * 32, y + 136), OBJ_32x16,
                    OBJ_TILE(YES_TILE + i * 4, 1, DuelSettings.choice ? 10 : 0));
        AddOamEntry(POSITION(120 + i * 32, y + 136), OBJ_32x16,
                    OBJ_TILE(NO_TILE + i * 4, 1, !DuelSettings.choice ? 10 : 0));
    }
}
