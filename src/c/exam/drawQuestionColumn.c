#include "global.h"
#include "structs/ExamScreen.h"
#include "structs/SysState.h"

s32 Mod(s32 a, s32 b);

/* the question scrolls through the 32 columns of the map */
void DrawQuestionColumn(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u32 place = screen->next_column + 7 * 32;
    u16 *top = (u16 *)((u8 *)&VRAM + 0x7000) + place;
    u16 *bottom;
    u16 tile = screen->text_column + 1;

    *top = tile;
    bottom = (u16 *)((u8 *)&VRAM + 0x7040) + place;
    *bottom = tile + 224;
    if (screen->question_size) screen->text_column = Mod(screen->text_column + 1, screen->question_size);
    screen->next_column = Mod(screen->next_column + 1, 32);
}
