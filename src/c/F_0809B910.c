#include "global.h"
#include "structs/ObjAnime.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelSettings.h"
#include "structs/LinkState.h"
#include "structs/SaveData.h"

extern const u16 ui_duel_number_glyphs_pal_token[];
void PulsePalette(u16 *dst, const u16 *src, u8 count, u32 pulse);
void DrawQuestionTitleBar(s32 x);

void F_0809B910(void) {
    s32 x = 0;
    u32 palette = LinkState.sio.multi.is_child == 0 ? 4 : 6;

    if (DuelSettings.step > 1) {
        x = DuelSettings.timer << (SAVE_ANIMATION_SPEED + 1);
        PulsePalette((u16 *)&OBJ_PLTT + palette * 16 + 11,
                     ui_duel_number_glyphs_pal_token + palette * 16 + 11, 4, 256);
    } else {
        PulsePalette((u16 *)&OBJ_PLTT + palette * 16 + 11,
                     ui_duel_number_glyphs_pal_token + palette * 16 + 11, 4, 0x600140);
    }
    {
        struct ObjAnime *object = &DuelFieldState.objects[0];

        object->palette = palette;
    }
    DrawQuestionTitleBar(x - 64);
}
