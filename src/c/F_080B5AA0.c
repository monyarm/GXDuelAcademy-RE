#include "global.h"
#include "game/card_list.h"

void F_080B56F4(void);
void RunDeckNaming(void);
void F_080B58B4(void);
void F_080AC5E8(void);
void DrawCardListSprites(void);
void F_080ACA14(void);
void F_080B6250(void);
void F_080B002C(void);

void F_080B5AA0(void) {
    switch (CardListScreen.unk_1818_1) {
        case 3:
            F_080B56F4();
            break;
        case 15:
            RunDeckNaming();
            break;
        case 10:
            F_080B58B4();
            break;
        case 14:
            F_080AC5E8();
            DrawCardListSprites();
            break;
        case 13:
            F_080ACA14();
            DrawCardListSprites();
            break;
        case 16:
            F_080B6250();
            DrawCardListSprites();
            F_080B002C();
            break;
        default:
            CardListQueue.unk_0_1 = 0;
            CardListQueue.end = 0;
            CardListQueue.first = 0;
            break;
    }
}
