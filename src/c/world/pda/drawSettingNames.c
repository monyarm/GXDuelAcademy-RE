#include "global.h"
#include "game/pda_settings.h"

/* four pieces each, the chosen one in the next palette */
void DrawSettingNames(void) {
    s32 y = SETTINGS_GAP + SETTINGS_TOP;
    s32 row, i;

    for (row = 0; row < SETTINGS_COUNT; row++) {
        s16 palette = 0;

        if (PdaSettings.row == row) palette = MAP_TILE(0, 1);
        for (i = 0; i < 4; i++)
            AddOamEntry(POSITION(i * 32, y), OBJ_32x16, (u16)(0x100 + row * 64 + palette + i * 4) + 0x400);
        y += SETTING_HEIGHT + SETTINGS_GAP;
    }
}
