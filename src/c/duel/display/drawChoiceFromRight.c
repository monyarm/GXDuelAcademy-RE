#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"

/* the same from the right */
void DrawChoiceFromRight(s32 out, s32 y, u16 tile) {
    s32 i;

    ObjAnimeSetAnim(&DuelFieldState.objects[0], 4, 1);
    ObjAnimeDraw(&DuelFieldState.objects[0], POSITION(48 + out, y), 0, 2);
    for (i = 0; i < 4; i++) {
        s32 left = 56;

        left = i * 32 + (out + left);
        AddOamEntry(POSITION(left, y + 8), OBJ_32x16, OBJ_TILE(tile + i * 4, 1, 0));
    }
}
