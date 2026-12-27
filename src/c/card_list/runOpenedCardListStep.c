#include "global.h"
#include "game/card_list.h"
#include "structs/PackOpening.h"

u16 ChooseOpenedCardsGroup(void);
void F_080D3130(void);
u16 F_080D3D58(void);
void F_080D3850(void);
void F_080D40A8(void);
void RunOpenedCardText(void);
void OpenedCardsScrollBarKeys(void);
void RunOpenedCardListInput(void);
void RunOpenedCardSettings(void);

s32 RunOpenedCardListStep(void) {
    switch (PackOpening.list_step) {
        case 1:
            return ChooseOpenedCardsGroup();
        case 0:
            F_080D3130();
            break;
        case 3:
            F_080D3850();
            break;
        case 4:
            F_080D40A8();
            break;
        case 7:
            RunOpenedCardText();
            break;
        case 9:
            RunOpenedCardListInput();
            break;
        case 2:
            if (!CHOSEN_CARD_MOVES) return F_080D3D58();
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
