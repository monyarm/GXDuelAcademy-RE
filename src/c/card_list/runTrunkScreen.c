#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/TrunkScreen.h"

s32 RunSmallDeckBox(void);
u16 RunTrunkStep(void);
void RunListNameDrawing(void);
void ScrollLongName(void);
void DrawTrunkSprites(void);

u32 RunTrunkScreen(void) {
    u32 done = 0;

    if (TrunkScreen.small_deck_box) {
        if (RunSmallDeckBox()) TrunkScreen.small_deck_box = 0;
    } else {
        done = RunTrunkStep();
        if (done != 0) {
            CardListScreen.rows_blended = 0;
            REG_DISPCNT &= ~DISPCNT_BG0 & 0xFFFF;
        }
    }
    if (!TrunkScreen.detail_shown) {
        RunListNameDrawing();
        ScrollLongName();
        DrawTrunkSprites();
    }
    return done;
}
