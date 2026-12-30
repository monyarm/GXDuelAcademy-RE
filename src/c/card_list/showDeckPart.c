#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void GroupCardListEntries(u32 half, u32 which);
void CountListedCards(void);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);
void DrawChosenCardInfo(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion motion);
void DrawChosenCardCounts(u32 list, u32 index);
void LoadChosenCardPicture(struct CardListEntry *entry);
void LoadDeckEditBackground(void);
void DrawCardListCursor(void);

/* the deck editor's second list shows another part of the deck */
void ShowDeckPart(DeckPart16 part) {
    struct CardListHalf *list = &CardListData.lists[1];

    if (CardListScreen.deck_part == part) return;
    /* the groups after these are others for Fusion Monsters */
    if ((CardListScreen.deck_part == DECK_PART_FUSION || part == DECK_PART_FUSION) &&
        list->group > CARD_GROUP_HIGH_LEVEL) {
        list->group = CARD_GROUP_ALL;
        CardListScreen.scroll[CardListData.active_list].top = 0;
        CardListScreen.scroll[CardListData.active_list].cursor = 0;
    }
    CardListScreen.deck_part = part;
    GroupCardListEntries(1, CardListScreen.deck_part);
    CountListedCards();
    CardListScreen.scroll[1].top = 0;
    CardListScreen.scroll[1].cursor = 0;
    list->chosen = LIST_PLACE(list->groups[list->group][0]);
    if (list->group_counts[list->group] == 0) {
        CardListScreen.mode = LIST_MODE_EMPTY;
        list->chosen = NO_LIST_ENTRY;
        CardListScreen.scroll[CardListData.active_list].cursor = 2;
        if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
        else ShowSecondListNames();
        DrawChosenCardInfo(NULL);
        SetCardMotion(CARD_MOTION_LEAVE);
    } else {
        struct CardListEntry *entry;

        CardListScreen.mode = LIST_MODE_CARDS;
        entry = &CardListData.lists[1].entries[list->chosen];
        if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
        else ShowSecondListNames();
        DrawChosenCardInfo(entry);
        DrawChosenCardCounts(1, list->chosen);
        LoadChosenCardPicture(entry);
        SetCardMotion(CARD_MOTION_COVER);
    }
    LoadDeckEditBackground();
    DrawCardListCursor();
}
