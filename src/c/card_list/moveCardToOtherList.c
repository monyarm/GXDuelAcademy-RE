#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

s32 CanMoveCardToOtherList(u32 from, u32 side, u32 card);
void AddCardToList(u32, u32, u32 side, u32 list, u32 card);
u32 FindRowOfCard(u32 list, u32 group, u32 card);
void StartCardFlight(u32 list, u32 card);
s32 FindCardInList(u32 list, u32 card);
s32 RemoveCardFromList(u32 a0, u32 list, u32 at);
void DrawFirstListPictures(void);
void DrawSecondListPictures(void);
void DrawListRow(u32 list, u32 row);
void RemoveListRow(u32 list, u32 row, u32 top);
void DrawCardListCursor(void);
void CountListedCards(void);

#define OTHER ((from + 1) & 1)

/* moves one copy of a card out of the list `from`; the other list closes the gap when it was the last one */
s32 MoveCardToOtherList(u16 side, u16 from, u16 card) {
    s32 mode = 0;
    struct CardListScreen *screen = &CardListScreen;
    struct CardListHalf *half;
    s32 from_row = -1;
    s32 to_row = -1;
    s32 row, count, at;
    u16 top, cursor;

    if (!CanMoveCardToOtherList(from, side, card)) return 0;
    half = &CardListData.lists[from];
    row = half->group_counts[0];
    AddCardToList(1, 0, side, from, card);
    if (!screen->scroll[from].as_pictures && row != half->group_counts[0]) {
        row = FindRowOfCard(from, half->group, card);
        row -= screen->scroll[from].top;
        if ((u32)row <= 4) from_row = row + screen->scroll[from].top;
    }

    StartCardFlight(OTHER, card);
    half = &CardListData.lists[OTHER];
    at = FindCardInList(OTHER, card);
    row = FindRowOfCard(OTHER, half->group, card);
    if (RemoveCardFromList(CardListScreen.deck_part == DECK_PART_MAIN, OTHER, at)) {
        count = half->group_counts[half->group];
        top = CardListScreen.scroll[OTHER].top;
        cursor = CardListScreen.scroll[OTHER].cursor;
        at = top + cursor;
        if (count == 0) {
            cursor = 2;
            top = 0;
            if (OTHER == CardListData.active_list) mode = LIST_MODE_EMPTY;
            to_row = 0;
        } else if (CardListScreen.scroll[CardListData.active_list].as_pictures) {
            if (at >= count - 1) {
                at = count - 1;
                if (count < CARDS_IN_ROW(35, 45, 70, )) {
                    top = 0;
                    cursor = at;
                } else {
                    cursor = CARDS_IN_ROW(28, 36, 56, ) + at % CARDS_IN_ROW(7, 9, 14, );
                    top = at - cursor;
                }
            } else if (at - cursor > count - CARDS_IN_ROW(35, 45, 70, )) {
                if (count < CARDS_IN_ROW(35, 45, 70, )) {
                    top = 0;
                    cursor = at;
                } else {
                    row = count;

                    row -= row % CARDS_IN_ROW(7, 9, 14, );
                    if (row == count) top = row - CARDS_IN_ROW(35, 45, 70, );
                    else top = row - CARDS_IN_ROW(28, 36, 56, );
                    cursor = at - top;
                }
            }
        } else {
            if (at >= count) {
                at = count - 1;
                if (count <= 4) {
                    top = 0;
                    cursor = at;
                } else {
                    cursor = 4;
                    top = count - 5;
                }
            } else if (top > count - 5) {
                if (count <= 4) {
                    top = 0;
                    cursor = at;
                } else top = count - 5;
            }
            row -= CardListScreen.scroll[OTHER].top;
            if ((u32)row <= 4) to_row = row + CardListScreen.scroll[OTHER].top;
        }
        row = CardListScreen.scroll[OTHER].top;
        CardListScreen.scroll[OTHER].cursor = cursor;
        CardListScreen.scroll[OTHER].top = top;
        if (count == 0) half->chosen = 0xFFF;
        else half->chosen = half->groups[half->group][top + cursor];
    }
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
    if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
    if (from_row >= 0) DrawListRow(from, from_row);
    if (to_row >= 0) RemoveListRow(OTHER, to_row, row);
    DrawCardListCursor();
    CountListedCards();
    CardListScreen.mode = mode;
    return 1;
}
