#include "global.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

/* draws the 8 digits of the password entered */
void F_080D6B68(u16 palette) {
    s32 i;

    for (i = 0; i < 8; i++)
        AddOamEntry(0x470000 | (128 + i * 12), OBJ_16x16,
                    (u16)(PASSWORD_SCREEN->digits[i] * 2 + 128 | (palette << 12 | 0x400)));
}
