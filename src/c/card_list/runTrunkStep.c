#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/TrunkScreen.h"

u16 F_080BFB2C(void);
void ShowTrunkCardDetail(void);
void ScrollTrunkBox(void);
u16 F_080C10B0(void);
void TrunkScrollBarKeys(void);
void F_080C0D10(void);

/* 1 when it is left */
u32 RunTrunkStep(void) {
    switch (TrunkScreen.step) {
        case 0:
            return F_080BFB2C();
        case 3:
            ShowTrunkCardDetail();
            break;
        case 7:
            ScrollTrunkBox();
            break;
        case 2:
            if (CardListScreen.card_motion <= CARD_MOTION_SHOWN) return F_080C10B0();
            break;
        case 8:
            if (CardListScreen.card_motion <= CARD_MOTION_SHOWN) TrunkScrollBarKeys();
            break;
        case 12:
            F_080C0D10();
            break;
        default:
            return 1;
    }
    return 0;
}
