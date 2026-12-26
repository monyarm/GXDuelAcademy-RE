#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelSettings.h"

/* the choice of who goes first: the chosen one in front in its own colors */
void DrawTurnOrderBox(s32 y) {
    s32 i;

    ObjAnimeSetAnim(&DuelFieldState.objects[0], 3, 1);
    ObjAnimeDraw(&DuelFieldState.objects[0], SCREEN_POSITION(0, y + 128), 0, 2);
    for (i = 0; i < 4; i++) {
        AddOamEntry(POSITION(i * 32, y + 136), OBJ_32x16,
                    (DuelSettings.choice ? 0xA400 : 0x400) | (0x350 + i * 4));
        AddOamEntry(POSITION(120 + i * 32, y + 136), OBJ_32x16,
                    (!DuelSettings.choice ? 0xA400 : 0x400) | (0x390 + i * 4));
    }
}
