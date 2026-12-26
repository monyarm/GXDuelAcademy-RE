#include "global.h"
#include "game/activation_settings.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

const char *GetEffectEventName(u32 event);

static inline void *BG_TILE(u32 tile) {
    return BG_TILE_ADDRESS(1, 0x6F + tile);
}

/* the text of a row of the activation settings: an event, grey where the card has no effect for it */
void DrawActivationSettingRow(s32 row) {
    u8 color = 7;
    s32 small = 0;
    s32 mask;
    const char *name;

    if (row < 0) row += GetActivationSettingCount();
    else if (row >= GetActivationSettingCount()) row = GetActivationSettingCount() - row;
    mask = MASK_BIT(activation_setting_events[row]);
    name = GetEffectEventName(activation_setting_events[row]);
    if (ACTIVATION_SETTING_SCREEN->allowed != -1) color = 6;
    if (!(mask & ACTIVATION_SETTING_SCREEN->allowed)) color = 2;
    if (GetTextWidth(name) > 208) small = 1;
    InitTextCanvasWrap(26, 4, 1, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    TextState.pixels_4bpp = 1;
    if (small) {
        DrawText(2, 4, 0x2008, name);
        DrawText(2, 4, color, name);
    } else {
        DrawText(2, 10, 0x2008, name);
        DrawText(2, 10, color, name);
    }
    CopyTextToBg(BG_TILE(104 * ACTIVATION_SETTING_SCREEN->row), 0);
    TextState.pixels_4bpp = 0;
}
