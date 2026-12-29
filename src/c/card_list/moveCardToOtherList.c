#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

s32 CanMoveCardToOtherList(u32 to, u32 side, u32 card);
void AddCardToList(u32, u32, u32 side, u32 list, u32 card);
u32 FindRowOfCard(u32 list, u32 group, u32 card);
void StartCardFlight(u32 list, u32 card);
s32 FindCardInList(u32 list, u32 card);
s32 RemoveCardFromList(u32 keep_side, u32 list, u32 at);
void DrawFirstListPictures(void);
void DrawSecondListPictures(void);
void DrawListRow(u32 list, u32 row);
void RemoveListRow(u32 list, u32 row, u32 top);
void DrawCardListCursor(void);
void CountListedCards(void);

#define FROM OTHER_LIST_OF(to)

/* one copy of a card moves to the list `to`; the list it leaves closes the gap when it was the last one */
s32 MoveCardToOtherList(u16 side, u16 to, u16 card) {
    enum CardListMode mode = 0;
    struct CardListScreen *screen = &CardListScreen;
    struct CardListHalf *half;
    s32 to_row = -1;
    s32 from_row = -1;
    s32 row, count, at;
    u16 top, cursor;

    if (!CanMoveCardToOtherList(to, side, card)) return 0;
    half = &CardListData.lists[to];
    row = half->group_counts[0];
    AddCardToList(1, 0, side, to, card);
    if (!screen->scroll[to].as_pictures && row != half->group_counts[0]) {
        row = FindRowOfCard(to, half->group, card);
        row -= screen->scroll[to].top;
        if ((u32)row <= 4) to_row = row + screen->scroll[to].top;
    }

    StartCardFlight(FROM, card);
    half = &CardListData.lists[FROM];
    at = FindCardInList(FROM, card);
    row = FindRowOfCard(FROM, half->group, card);
    if (RemoveCardFromList(CardListScreen.deck_part == DECK_PART_MAIN, FROM, at)) {
        count = half->group_counts[half->group];
        top = CardListScreen.scroll[FROM].top;
        cursor = CardListScreen.scroll[FROM].cursor;
        at = top + cursor;
        if (count == 0) {
            cursor = 2;
            top = 0;
            if (FROM == CardListData.active_list) mode = LIST_MODE_EMPTY;
            from_row = 0;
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
            row -= CardListScreen.scroll[FROM].top;
            if ((u32)row <= 4) from_row = row + CardListScreen.scroll[FROM].top;
        }
        row = CardListScreen.scroll[FROM].top;
        CardListScreen.scroll[FROM].cursor = cursor;
        CardListScreen.scroll[FROM].top = top;
        if (count == 0) half->chosen = NO_LIST_ENTRY;
        else half->chosen = half->groups[half->group][top + cursor];
    }
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
    if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
    if (to_row >= 0) DrawListRow(to, to_row);
    if (from_row >= 0) RemoveListRow(FROM, from_row, row);
    DrawCardListCursor();
    CountListedCards();
    CardListScreen.mode = mode;
    return 1;
}
