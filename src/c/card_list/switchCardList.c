#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void ShowEmptyCardList(void);
void SetCardMotion(enum CardMotion motion);
void ShowCardAtCursor(void);
void CopyDeckEditMap(enum CardListView view);
void PlaySfx(enum Sound sound);

#define OTHER_LIST CardListData.lists[OTHER_LIST_OF(list)]

void SwitchCardList(u16 list) {
    u16 last, at, row;
    struct CardListHalf *half;

    if (CardListData.active_list == list) return;
    if (CardListData.screen != LIST_SCREEN_DECK_EDITOR && CardListData.screen != LIST_SCREEN_SIDE_DECK_EDITOR)
        return;
    if (OTHER_LIST.group_counts[OTHER_LIST.group] == 0) row = 2;
    else if (ACTIVE_SCROLL.as_pictures) row = ACTIVE_SCROLL.cursor / CARDS_IN_ROW(7, 9, 14, );
    else row = ACTIVE_SCROLL.cursor;
    CardListData.active_list = list;
    half = &ACTIVE_LIST;
    if (half->group_counts[half->group] == 0) {
        ShowEmptyCardList();
    } else {
        last = ACTIVE_LIST.group_counts[ACTIVE_LIST.group] - 1;
        if (ACTIVE_SCROLL.as_pictures) {
            if (CardListData.active_list == 1) {
                at = row * CARDS_IN_ROW(7, 9, 14, );
                if (ACTIVE_SCROLL.top + at > last)
                    at = last / CARDS_IN_ROW(7, 9, 14, ) * CARDS_IN_ROW(7, 9, 14, );
                ACTIVE_SCROLL.cursor = at;
            } else {
                ACTIVE_SCROLL.cursor = (row + 1) * CARDS_IN_ROW(7, 9, 14, ) - 1;
            }
        } else {
            ACTIVE_SCROLL.cursor = row;
        }
        if (ACTIVE_SCROLL.top + ACTIVE_SCROLL.cursor >= last) ACTIVE_SCROLL.cursor = last - ACTIVE_SCROLL.top;
        CardListScreen.mode = LIST_MODE_CARDS;
        SetCardMotion(CARD_MOTION_COVER);
        ShowCardAtCursor();
    }
    if (CardListData.active_list == 1) CopyDeckEditMap(LIST_VIEW_SECOND);
    else CopyDeckEditMap(LIST_VIEW_BOTH);
    PlaySfx(SOUND_CURSOR);
}
