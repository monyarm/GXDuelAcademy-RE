#include "global.h"
#include "structs/CardListScreen.h"
#include "structs/TrunkScreen.h"

u16 RunTrunkCardList(void);
void ShowTrunkCardDetail(void);
void ScrollTrunkBox(void);
u16 RunTrunkDeckMenu(void);
void TrunkScrollBarKeys(void);
void RunTrunkDeckEditor(void);

/* 1 when it is left */
u32 RunTrunkStep(void) {
    switch (TrunkScreen.step) {
        case 0:
            return RunTrunkCardList();
        case 3:
            ShowTrunkCardDetail();
            break;
        case 7:
            ScrollTrunkBox();
            break;
        case 2:
            if (CardListScreen.card_motion <= CARD_MOTION_SHOWN) return RunTrunkDeckMenu();
            break;
        case 8:
            if (CardListScreen.card_motion <= CARD_MOTION_SHOWN) TrunkScrollBarKeys();
            break;
        case 12:
            RunTrunkDeckEditor();
            break;
        default:
            return 1;
    }
    return 0;
}
