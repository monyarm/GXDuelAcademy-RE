#include "global.h"
#include "game/pda_settings.h"
#include "structs/SysState.h"

/* its four frames, forwards and back again */
void DrawSettingsCursor(void) {
    s32 frame = (u16)((SysState.vblank_count >> 3) % 7u);
    s32 y = SETTINGS_GAP + SETTINGS_TOP;
    s32 i;

    if (frame > 3) frame = 6 - frame;
    y += PdaSettings.row * (SETTINGS_GAP + SETTING_HEIGHT);
    for (i = 0; i < 3; i++)
        AddOamEntry(POSITION(i * 32 + 16, y), OBJ_32x16, OBJ_TILE(frame * 64 + 16 + i * 4, 2, 4));
}
