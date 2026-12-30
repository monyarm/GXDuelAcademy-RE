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
        case LIST_MODE_CARDS:
            return RunTrunkCardList();
        case LIST_MODE_CARD_DETAILS:
            ShowTrunkCardDetail();
            break;
        case LIST_MODE_DESCRIPTION:
            ScrollTrunkBox();
            break;
        case LIST_MODE_MENU:
            if (CardListScreen.card_motion <= CARD_MOTION_SHOWN) return RunTrunkDeckMenu();
            break;
        case LIST_MODE_SCROLL_BAR:
            if (CardListScreen.card_motion <= CARD_MOTION_SHOWN) TrunkScrollBarKeys();
            break;
        case LIST_MODE_DECK_EDITOR:
            RunTrunkDeckEditor();
            break;
        default:
            return 1;
    }
    return 0;
}
