#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"

/* `up` lines above its place */
void DrawQuestionTitleBar(s32 up) {
    s32 i;

    ObjAnimeSetAnim(&DuelFieldState.objects[0], 3, 1);
    ObjAnimeDraw(&DuelFieldState.objects[0], SCREEN_POSITION(0, -up + 512), 0, 2);
    for (i = 0; i <= 7; i++)
        AddOamEntry(POSITION(i * 32, 520 - up), OBJ_32x16, OBJ_TILE(0x1C0 + i * 4, 1, 0));
}
