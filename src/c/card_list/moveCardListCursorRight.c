#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void SetCardMotion(enum CardMotion);
void ShowCardAtCursor(void);
void PlaySfx(enum Sound id);

/* 0 at the end of the row */
s32 MoveCardListCursorRight(void) {
    s32 cursor = CardListScreen.scroll[CardListData.active_list].cursor;
    s32 column;

    if (CardListScreen.view != LIST_VIEW_BOTH) {
        if (CardListScreen.view == LIST_VIEW_SMALL_PICTURES) column = (u16)(cursor % 9);
        else column = (u16)(cursor % 14);
    } else {
        column = (u16)(cursor % 7);
    }
    if (CardListScreen.view != LIST_VIEW_BOTH) {
        if (CardListScreen.view == LIST_VIEW_SMALL_PICTURES) {
            if (column <= 7) goto move;
            goto end;
        } else {
            if (column <= 12) goto move;
            goto end;
        }
    } else {
        if (column > 5) goto end;
    }
move:
    CardListScreen.scroll[CardListData.active_list].cursor = cursor + 1;
    SetCardMotion(CARD_MOTION_UNCOVER);
    ShowCardAtCursor();
    PlaySfx(SOUND_CURSOR);
    return 1;
end:
    PlaySfx(SOUND_ERROR);
    return 0;
}
