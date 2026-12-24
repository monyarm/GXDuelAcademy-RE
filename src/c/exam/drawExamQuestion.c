#include "global.h"
#include "game/text.h"
#include "structs/SysState.h"
#include "structs/TextState.h"
#include "structs/Unk1DC.h"

void CopyTextToBg(void *dst, u16 background);

/* draws the exam question, without its format codes (@ and a digit), with a shadow */
void DrawExamQuestion(void) {
    struct Unk1DC *screen = SysState.unk_1DC;
    const u8 *src = (u8 *)screen->unk_58;
    u8 *text = TextState.pixels + 0xFDFE;
    u8 *dst = text;
    s32 shadow = 1;

    while (*src) {
        if (src[0] == '@' && (u8)(src[1] - '0') <= 9) src += 2;
        else *dst++ = *src++;
    }
    *dst = 0;
    REG_DISPCNT &= ~DISPCNT_BG0;
    TextState.large = 1;
    TextState.wrap = 1;
    TextState.glyphs = font_desc_glyphs[TextState.ascii][TextState.large];
    InitTextCanvasClip(20, 20, 1, 2);
    if (shadow == 1) {
        DrawText(1, 1, 0x108, text);
        TextState.wrap_width--;
        DrawText(0, 0, 0x107, screen->unk_58);
        TextState.wrap_width++;
    } else {
        DrawText(0, 0, 0x107, screen->unk_58);
    }
    CopyTextToBg((u8 *)&VRAM + 0x20, 0);
    screen->unk_4C = TextState.bottom;
}
