#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void CopyDeckEditMap(enum CardListView which);
void ScrollToFullRows(u32 top, u32 cursor);
void ScrollToListEntry(u32 entry);
void DrawCardListCursor(void);
void DrawNoCardsMessage(u32 list);
void DrawBothLists(void);

void ChangeListView(u16 view) {
    u16 first = 0;
    u16 second = 0;

    if (CardListScreen.view == view) return;
    if (CardListData.screen != LIST_SCREEN_DECK_EDITOR && CardListData.screen != LIST_SCREEN_SIDE_DECK_EDITOR)
        return;
    {
        {
            CardListScreen.view = view;
            switch (CardListScreen.view) {
                case LIST_VIEW_FIRST:
                    first = 1;
                    CopyDeckEditMap(0);
                    if (CardListScreen.scroll[CardListData.active_list].as_pictures)
                        ScrollToFullRows(CardListScreen.scroll[CardListData.active_list].top,
                                         CardListScreen.scroll[CardListData.active_list].cursor);
                    break;
                case LIST_VIEW_SECOND:
                    second = 1;
                    CopyDeckEditMap(3);
                    if (CardListScreen.scroll[CardListData.active_list].as_pictures)
                        ScrollToFullRows(CardListScreen.scroll[CardListData.active_list].top,
                                         CardListScreen.scroll[CardListData.active_list].cursor);
                    break;
                case LIST_VIEW_BOTH:
                    second = 1;
                    first = 1;
                    if (CardListData.active_list == 1) CopyDeckEditMap(2);
                    else CopyDeckEditMap(1);
                    if (CardListScreen.scroll[CardListData.active_list].as_pictures &&
                        CardListScreen.scroll[CardListData.active_list].cursor >= CARDS_IN_ROW(35, 45, 70, ))
                        ScrollToListEntry(CardListScreen.scroll[CardListData.active_list].top +
                                          CardListScreen.scroll[CardListData.active_list].cursor);
                    break;
            }
            DrawCardListCursor();
            if (first && CardListData.lists[0].group_counts[CardListData.lists[0].group] == 0)
                DrawNoCardsMessage(0);
            if (second && CardListData.lists[1].group_counts[CardListData.lists[1].group] == 0)
                DrawNoCardsMessage(1);
            DrawBothLists();
        }
    }
}
