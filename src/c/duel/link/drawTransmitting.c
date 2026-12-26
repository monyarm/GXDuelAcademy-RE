#include "global.h"
#include "structs/LinkState.h"
#include "game/duel_setup.h"

extern const u16 ui_duel_number_glyphs_pal_token[];
void PulsePalette(u16 *dst, const u16 *src, u8 count, u32 pulse);

/* the bar with "Transmitting", whose color pulses */
void DrawTransmitting(void) {
    s32 x = 0;
    u32 palette = LinkState.sio.multi.is_child == 0 ? FIRST_COLOR : SECOND_COLOR;

    if (DuelSettings.step > 1) {
        x = DuelSettings.timer << (SAVE_ANIMATION_SPEED + 1);
        PulsePalette(OBJ_COLOR(0xB + palette * 16), ui_duel_number_glyphs_pal_token + palette * 16 + 11, 4,
                     256);
    } else {
        PulsePalette(OBJ_COLOR(0xB + palette * 16), ui_duel_number_glyphs_pal_token + palette * 16 + 11, 4,
                     0x600140);
    }
    ObjAnimeSetPalette(SETUP_BOX, palette);
    DrawQuestionTitleBar(x - 64);
}
