#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawChosenCardInfo(struct CardListEntry *entry);
void FastClearMemory(void *dst, s32 size);
void SaveEditedDeck(void);
void GroupCardListEntries(u32 list, enum DeckPart part);
void CopyDeckEditMap(enum CardListView which);
void DrawDeckCursor(u32 whole);
void DrawDeckListRows(void);
void DrawDeckListTitles(void);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);

u16 ShowDeckList(u16 deck) {
    switch (CardListScreen.box_frame) {
        case 0:
            CardListData.active_list = 1;
            CardListScreen.scroll[0].drawing_names = 0;
            CardListScreen.scroll[1].drawing_names = 0;
            DrawChosenCardInfo(NULL);
            FastClearMemory(&CardListScreen.bg_maps[1][4], 640);
            if (!CardListScreen.deck_list_shown) {
                CardListScreen.deck = deck;
                if (!CardListData.tutorial) SaveEditedDeck();
                CardListScreen.scroll[CardListData.active_list].top = 0;
                CardListScreen.scroll[CardListData.active_list].cursor = 0;
                CardListData.lists[CardListData.active_list].group = 0;
                CardListScreen.deck_part = DECK_PART_ALL;
                GroupCardListEntries(1, CardListScreen.deck_part);
                CardListScreen.deck_list_shown = 1;
            }
            CopyDeckEditMap(4);
            DrawDeckCursor(1);
            CardListScreen.box_frame++;
            break;
        case 1:
            CardListScreen.view = LIST_VIEW_SMALL_PICTURES;
            DrawDeckListRows();
            DrawDeckListTitles();
            CardListScreen.box_frame++;
            break;
        case 2:
            if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
            else ShowSecondListNames();
            CardListScreen.box_frame = 0;
            CardListQueue.box_moving = 0;
            return 1;
    }
    return 0;
}
