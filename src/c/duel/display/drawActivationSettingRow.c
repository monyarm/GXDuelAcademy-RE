#include "global.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/TextState.h"

struct Work
{
    u16 unk_0;
    u16 slot;
    u8 unk_4[8];
    s32 settings;
};
#define WORK ((struct Work *)&ScreenWork)

extern const u16 activation_setting_events[];
s32 GetActivationSettingCount(void);
const char *GetEffectEventName(u32 event);

#ifdef REGION_JP
#define IN_ENGLISH (SAVE_LANGUAGE != 0)
#else
#define IN_ENGLISH (!IS_JAPANESE_ROM())
#endif

static inline void *BG_TILE(u32 tile) {
    return (u8 *)&VRAM + 0x4DE0 + tile * 32;
}

/* the text of a row of the activation settings: an event, lit when effects are asked for at it */
void DrawActivationSettingRow(s32 row) {
    u8 color = 7;
    s32 small = 0;
    s32 mask;
    const char *name;

    if (row < 0) row += GetActivationSettingCount();
    else if (row >= GetActivationSettingCount()) row = GetActivationSettingCount() - row;
    mask = 1 << activation_setting_events[row];
    name = GetEffectEventName(activation_setting_events[row]);
    if (WORK->settings != -1) color = 6;
    if (!(mask & WORK->settings)) color = 2;
    if (GetTextWidth(name) > 208) small = 1;
    InitTextCanvasWrap(26, 4, 1, 2);
    TextState.ascii = IN_ENGLISH;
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
    CopyTextToBg(BG_TILE(104 * WORK->slot), 0);
    TextState.pixels_4bpp = 0;
}
