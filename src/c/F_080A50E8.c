#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"
void F_080A60A0(s16 text, void *tiles, u16 color, u32);
void Unpack4bppTo8bpp(void *dst, const void *tiles, u32, u32 size);
extern const u8 *const exam_ui_tiles_table[];
struct ExamAnswers
{
    u8 unk_0[0x258];
    u16 count;
    s16 texts[4];
};

/* draws the answers of a question, each in its own colors */
void F_080A50E8(void) {
    struct ExamAnswers *screen = (struct ExamAnswers *)SysState.unk_1DC;
    u8 *tiles = (u8 *)&VRAM + 0x4040;
    u32 i;

    REG_DISPCNT &= ~DISPCNT_BG2;
    for (i = 0; i < screen->count; i++) {
        F_080A60A0(screen->texts[i], tiles, i * 64 + 16, 0);
        tiles += 0x640;
    }
    tiles = (u8 *)&VRAM + 0x5300;
    Unpack4bppTo8bpp(tiles, exam_ui_tiles_table[24], 0, 0x180);
    tiles += 0x180;
    Unpack4bppTo8bpp(tiles, exam_ui_tiles_table[25], 0, 0x180);
}
