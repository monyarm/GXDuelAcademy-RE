#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/LaterScreen.h"
#include "structs/SysState.h"

extern const s32 font_desc_width[2][2];
extern const s32 font_desc_height[2][2];
s32 FadeIn(u32 speed);
s32 FadeOut(u32 speed);
s32 StringLength(const char *text);

/* for 3 seconds, or until a key is pressed; 1 when it is gone */
s32 ShowAfterAFewTurns(void) {
    switch (LaterScreen.step) {
        case 0:
            InitTextCanvas(32, 4);
            TextState.ascii = 0;
            TextState.large = 1;
            SELECT_FONT_GLYPHS();
            DrawText(120 - font_desc_width[1][TextState.large] * StringLength(str_after_a_few_turns) / 2,
                     16 - font_desc_height[TextState.ascii][TextState.large] / 2, 0x87,
                     str_after_a_few_turns);
            CopyTextToBg(BG_TILE_ADDRESS(1, 0x10), 0);
            LaterScreen.step++;
            return 0;
        case 1:
            REG_DISPCNT |= DISPCNT_OBJ | DISPCNT_BG0;
            if (FadeIn(1)) {
                LaterScreen.frames = 0;
                LaterScreen.step++;
            }
            return 0;
        case 2:
            LaterScreen.frames++;
            if (LaterScreen.frames > 180 || SysState.keys_pressed & (KEY_A | KEY_B) ||
                SysState.keys_held & KEY_R)
                LaterScreen.step++;
            return 0;
        default:
            if (FadeOut(1)) {
                REG_DISPCNT = 0;
                return 1;
            }
            return 0;
    }
    return 0;
}
