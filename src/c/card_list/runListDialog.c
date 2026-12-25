#include "global.h"
#include "game/card_list.h"

void ShowListCardDetails(void);
void RunDeckNaming(void);
void ShowListCardSettings(void);
void AskCopyDeck(void);
void DrawCardListSprites(void);
void AskEraseDeck(void);
void ChooseRelatedCard(void);
void ScrollLongName(void);

void RunListDialog(void) {
    switch (CardListScreen.mode) {
        case LIST_MODE_CARD_DETAILS:
            ShowListCardDetails();
            break;
        case LIST_MODE_NAME_DECK:
            RunDeckNaming();
            break;
        case LIST_MODE_CARD_SETTINGS:
            ShowListCardSettings();
            break;
        case LIST_MODE_COPY_DECK:
            AskCopyDeck();
            DrawCardListSprites();
            break;
        case LIST_MODE_ERASE_DECK:
            AskEraseDeck();
            DrawCardListSprites();
            break;
        case LIST_MODE_RELATED_CARDS:
            ChooseRelatedCard();
            DrawCardListSprites();
            ScrollLongName();
            break;
        default:
            SET_LIST_DIALOG_OPEN(0);
            break;
    }
}
