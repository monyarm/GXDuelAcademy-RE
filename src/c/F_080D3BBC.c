#include "global.h"
#include "game/card_list.h"
#include "structs/PackOpening.h"

u16 ChooseOpenedCardsOrder(void);
void F_080D3130(void);
u16 F_080D3D58(void);
void F_080D3850(void);
void F_080D40A8(void);
void F_080D3AF4(void);
void OpenedCardsScrollBarKeys(void);
void F_080D36AC(void);
void F_080D4374(void);

s32 F_080D3BBC(void) {
    switch (PackOpening.unk_17A4_9) {
        case 1:
            return ChooseOpenedCardsOrder();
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
            F_080D3AF4();
            break;
        case 9:
            F_080D36AC();
            break;
        case 2:
            if (!CARD_LIST_BOX_MOVING) return F_080D3D58();
            break;
        case 8:
            if (!CARD_LIST_BOX_MOVING) OpenedCardsScrollBarKeys();
            break;
        case 10:
            F_080D4374();
            break;
        default:
            return 1;
    }
    return 0;
}
