#include "global.h"
#include "game/text.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

/* the question in one line, to scroll by under the cards */
void DrawQuestionLine(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    const u8 *text = (const u8 *)screen->question_text;
    u8 *out = TextState.pixels;

    REG_DISPCNT &= ~DISPCNT_BG0;
    TextState.large = 1;
    TextState.wrap = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvas(224, 2);
    DrawText(0, 4, TEXT_UNREAD | TEXT_ON(TEXT_WHITE, TEXT_BLUE), text);
    CopyTextToBg(BG_TILE_ADDRESS(0, 1), 0);
    /* the width without the color codes */
    while (*text) {
        if (*text == '@') text += 2;
        else *out++ = *text++;
    }
    screen->question_size = (GetTextWidth(TextState.pixels) + 7) >> 3;
    screen->text_column = 0;
    screen->next_column = 30;
    screen->scroll_x = 0;
    screen->picture_scroll = 0;
}
