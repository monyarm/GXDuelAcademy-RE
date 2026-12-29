#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SaveData.h"

void FillListWithTutorialCards(u32 list, u32 deck);
void FillListWithEditedDeck(u32 list, u32 deck);
void CountListedCards(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);
void CopyDeckEditMap(enum CardListView view);
void DrawListTitles(void);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion motion);
void DrawCardListCursor(void);
void FastClearMemory(void *dst, s32 size);

void EditDeck(u16 deck) {
    struct CardListHalf *list = &ACTIVE_LIST;
    struct CardListEntry *entry;
    u32 mask = LIST_PLACE(~0);

    CardListData.deck = deck;
    if (CardListData.tutorial) {
        FillListWithTutorialCards(1, deck);
    } else {
        FillListWithEditedDeck(1, deck);
        SAVE_DECK = deck;
    }
    CountListedCards();
    if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
    else ShowSecondListNames();
    CardListScreen.deck_list_shown = 0;
    CardListScreen.view = LIST_VIEW_SECOND;
    CopyDeckEditMap(3);
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
    else ShowFirstListNames();
    if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
    else ShowSecondListNames();
    DrawListTitles();
    DrawChosenCardInfo(NULL);
    FastClearMemory(CardListScreen.bg_maps[2], 256);
    FastClearMemory(CardListScreen.bg_maps[2][14], 384);
    if (list->count != 0) {
        CardListScreen.mode = LIST_MODE_CARDS;
        list->chosen = list->groups[CARD_GROUP_ALL][0] & mask;
        entry = &ACTIVE_LIST.entries[ACTIVE_LIST.chosen];
        DrawChosenCardInfo(entry);
        DrawChosenCardCounts(CardListData.active_list, list->chosen);
        LoadChosenCardPicture(entry);
        SetCardMotion(CARD_MOTION_ENTER);
    } else {
        CardListScreen.mode = LIST_MODE_EMPTY;
        list->chosen = NO_LIST_ENTRY;
        ACTIVE_SCROLL.cursor = 2;
    }
    DrawCardListCursor();
    CardListQueue.box_moving = 0;
}
