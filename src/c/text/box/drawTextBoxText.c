#include "global.h"
#include "game/text.h"
#include "game/textbox.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

#define PLAIN_TEXT_END 0xFFFE /* in the canvas */

/* the text and its shadow, which is drawn from a copy without the color codes at the end of the canvas; without a
   shadow if there is no room for that */
void DrawTextBoxText(const void *text) {
    struct TextBox *box = SysState.text_box;
    s32 shadow = 1;
    u8 *plain = (u8 *)text;
    u32 large, gap, size, length;

    if (box == NULL) return;
    large = TEXT_BOX_FONT(box);
    gap = TextBoxLineGap(box);
    if (box->canvas == NULL) return;
    size = (box->height - 2) * 0x400;
    length = 0;
    while (*plain != 0) {
        if (*plain == '@') {
            plain += 2;
        } else {
            length++;
            plain++;
        }
    }
    if (PLAIN_TEXT_END - length < size) {
        shadow = 0;
    } else {
        const u8 *from;
        u8 *to;

        plain = (u8 *)box->canvas + (PLAIN_TEXT_END - length);
        from = text;
        to = plain;
        while (*from != 0) {
            if (from[0] == '@' && (u8)(from[1] - '0') <= 9) from += 2;
            else *to++ = *from++;
        }
        *to = 0;
    }
    InitTextCanvasClip(box->width - 2, box->height - 2, 1, gap);
    TextState.wrap = 1;
    TextState.large = large;
    TextState.line_gap = gap;
    SELECT_FONT_GLYPHS();
    if (shadow == 1) DrawText(1, 1, TEXT_BOX_TEXT_STYLE(large, 8), plain);
    TextState.wrap_width--;
    DrawText(0, 0, TEXT_BOX_TEXT_STYLE(large, 7), text);
    TextState.wrap_width++;
    if (box->flags & TEXT_BOX_ON_BG)
        DrawTextOnBg((u8 *)(((&REG_BG0CNT)[box->bg] & 12) << 12) + (box->tile * 32 + (u32)&VRAM), 0);
    else DrawTextOnObj((u8 *)&OBJ_VRAM + 0x420 + box->tile * 32, 0);
}
