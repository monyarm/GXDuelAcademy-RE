#include "global.h"
#include "game/card_list.h"

void F_080B56F4(void);
void RunDeckNaming(void);
void ShowListCardSettings(void);
void F_080AC5E8(void);
void DrawCardListSprites(void);
void AskEraseDeck(void);
void F_080B6250(void);
void F_080B002C(void);

void F_080B5AA0(void) {
    switch (CardListScreen.mode) {
        case 3:
            F_080B56F4();
            break;
        case LIST_MODE_NAME_DECK:
            RunDeckNaming();
            break;
        case LIST_MODE_CARD_SETTINGS:
            ShowListCardSettings();
            break;
        case 14:
            F_080AC5E8();
            DrawCardListSprites();
            break;
        case LIST_MODE_ERASE_DECK:
            AskEraseDeck();
            DrawCardListSprites();
            break;
        case LIST_MODE_RELATED_CARDS:
            F_080B6250();
            DrawCardListSprites();
            F_080B002C();
            break;
        default:
            CardListQueue.menu_open = 0;
            CardListQueue.end = 0;
            CardListQueue.first = 0;
            break;
    }
}
