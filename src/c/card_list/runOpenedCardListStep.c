#include "global.h"
#include "game/card_list.h"
#include "structs/PackOpening.h"

u16 ChooseOpenedCardsGroup(void);
void RunOpenedCardListNavigation(void);
u16 RunOpenedCardMenu(void);
void RunOpenedCardDetail(void);
void RunOpenedCardSortBox(void);
void RunOpenedCardText(void);
void OpenedCardsScrollBarKeys(void);
void RunOpenedCardListInput(void);
void RunOpenedCardSettings(void);

s32 RunOpenedCardListStep(void) {
    switch (PackOpening.mode) {
        case LIST_MODE_GROUPS:
            return ChooseOpenedCardsGroup();
        case LIST_MODE_CARDS:
            RunOpenedCardListNavigation();
            break;
        case LIST_MODE_CARD_DETAILS:
            RunOpenedCardDetail();
            break;
        case LIST_MODE_SORT_BOX:
            RunOpenedCardSortBox();
            break;
        case LIST_MODE_DESCRIPTION:
            RunOpenedCardText();
            break;
        case LIST_MODE_EMPTY:
            RunOpenedCardListInput();
            break;
        case LIST_MODE_MENU:
            if (!CHOSEN_CARD_MOVES) return RunOpenedCardMenu();
            break;
        case LIST_MODE_SCROLL_BAR:
            if (!CHOSEN_CARD_MOVES) OpenedCardsScrollBarKeys();
            break;
        case LIST_MODE_CARD_SETTINGS:
            RunOpenedCardSettings();
            break;
        default:
            return 1;
    }
    return 0;
}
