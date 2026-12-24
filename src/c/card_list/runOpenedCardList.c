#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"

s32 RunOpenedCardListStep(void);
void F_080B3884(void);
void F_080B002C(void);
void F_080D2BE8(void);
void DrawPackOpeningList(void);

/* the list of the opened cards; 1 when it is closed */
s32 RunOpenedCardList(void) {
    u16 done = RunOpenedCardListStep();

    if (done) {
        CardListScreen.unk_1818_0 = 0;
        REG_DISPCNT &= ~DISPCNT_BG0;
    }
    if (PackOpening.unk_17A4_8) return done;
    F_080B3884();
    F_080B002C();
    F_080D2BE8();
    DrawPackOpeningList();
    return done;
}
