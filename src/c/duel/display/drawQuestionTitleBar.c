#include "global.h"
#include "game/duel_setup.h"

/* `up` lines above its place */
void DrawQuestionTitleBar(s32 up) {
    s32 i;

    ObjAnimeSetAnim(SETUP_BOX, 3, 1);
    ObjAnimeDraw(SETUP_BOX, SCREEN_POSITION(0, -up + 512), 0, 2);
    for (i = 0; i <= 7; i++)
        AddOamEntry(POSITION(i * 32, 520 - up), OBJ_32x16, OBJ_TILE(QUESTION_TILE + i * 4, 1, 0));
}
