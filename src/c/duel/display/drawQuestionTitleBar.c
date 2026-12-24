#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"

/* draws the bar behind a question's title, `up` lines above its place */
void DrawQuestionTitleBar(s32 up) {
    s32 i;

    ObjAnimeSetAnim(&DuelFieldState.unk_38, 3, 1);
    ObjAnimeDraw(&DuelFieldState.unk_38, SCREEN_POSITION(0, -up + 512), 0, 2);
    for (i = 0; i <= 7; i++) AddOamEntry(i * 32 | (520 - up) << 16, OBJ_32x16, OBJ_TILE(0x1C0 + i * 4, 1, 0));
}
