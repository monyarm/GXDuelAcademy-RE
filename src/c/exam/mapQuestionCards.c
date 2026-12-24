#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

/* 5x5 tiles for each card and 2x3 for the sign after it */
void MapQuestionCards(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u16 tile = 2;
    u16 *count = &screen->question_card_count;
    u16 *map = (u16 *)((u8 *)&VRAM + 0x7882);
    u32 i;

    if (*count == 2) map += 2;
    for (i = 0; i < screen->question_card_count;) {
        u16 *out = map;
        u16 sign = i < screen->question_card_count - 1u ? 152 : 164;
        u32 x, y;

        for (y = 0; y < 5; y++) {
            for (x = 0; x < 5; x++) {
                *out++ = tile / 2;
                tile += 2;
            }
            out += 27;
        }
        map += 5;
        i++;
        out = map + 32;
        for (y = 0; y < 3; y++) {
            for (x = 0; x < 2; x++) {
                *out++ = sign / 2;
                sign += 2;
            }
            out += 30;
        }
        map += 2;
    }
}
