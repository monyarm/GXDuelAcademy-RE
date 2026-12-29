#include "global.h"
#include "structs/TextState.h"
#include "structs/SysState.h"
#include "structs/ExamScreen.h"

void LoadExamCard(s32 card, void *tiles, u16 color, u16 is_obj);
void Unpack4bppTo8bpp(void *dst, const void *tiles, u32, u32 size);
extern const u8 *const exam_ui_tiles_table[];

/* each in its own colors */
void DrawExamAnswers(void) {
    struct ExamScreen *screen = SysState.exam_screen;
    u8 *tiles = BG_TILE_ADDRESS(1, 2);
    u32 i;

    REG_DISPCNT &= ~DISPCNT_BG2;
    for (i = 0; i < screen->question_card_count; i++) {
        LoadExamCard(screen->question_cards[i], tiles, i * 64 + 16, 0);
        tiles += 0x640;
    }
    tiles = BG_TILE_ADDRESS(1, 0x98);
    Unpack4bppTo8bpp(tiles, exam_ui_tiles_table[24], 0, 0x180);
    tiles += 0x180;
    Unpack4bppTo8bpp(tiles, exam_ui_tiles_table[25], 0, 0x180);
}
