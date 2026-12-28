#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

s32 RunOpenedCardListStep(void);
void RunListNameDrawing(void);
void ScrollLongName(void);
void UpdatePackListScroll(void);
void DrawPackOpeningList(void);

/* the list of the opened cards; 1 when it is closed */
s32 RunOpenedCardList(void) {
    u16 done = RunOpenedCardListStep();

    if (done) {
        CardListScreen.rows_blended = 0;
        REG_DISPCNT &= ~DISPCNT_BG0;
    }
    if (PackOpening.settings_open) return done;
    RunListNameDrawing();
    ScrollLongName();
    UpdatePackListScroll();
    DrawPackOpeningList();
    return done;
}
