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
    switch (PackOpening.list_step) {
        case 1:
            return ChooseOpenedCardsGroup();
        case 0:
            RunOpenedCardListNavigation();
            break;
        case 3:
            RunOpenedCardDetail();
            break;
        case 4:
            RunOpenedCardSortBox();
            break;
        case 7:
            RunOpenedCardText();
            break;
        case 9:
            RunOpenedCardListInput();
            break;
        case 2:
            if (!CHOSEN_CARD_MOVES) return RunOpenedCardMenu();
            break;
        case 8:
            if (!CHOSEN_CARD_MOVES) OpenedCardsScrollBarKeys();
            break;
        case 10:
            RunOpenedCardSettings();
            break;
        default:
            return 1;
    }
    return 0;
}
