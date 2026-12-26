#include "global.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void DrawEnteredPassword(u16 palette) {
    s32 i;

    for (i = 0; i < 8; i++)
        AddOamEntry(0x470000 | (128 + i * 12), OBJ_16x16,
                    (u16)(PASSWORD_SCREEN->digits[i] * 2 + 128 | MAP_TILE(0x400, palette)));
}
