#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void SetCardMotion(enum CardMotion);
void ShowCardAtCursor(void);
void PlaySfx(enum Sound);

/* 0 if the cursor is in the first column */
s32 MoveCardListCursorLeft(void) {
    s32 cursor = CardListScreen.scroll[CardListData.active_list].cursor;
    u16 column;
    s32 moved;

    if (CardListScreen.view != LIST_VIEW_BOTH) {
        if (CardListScreen.view == LIST_VIEW_SMALL_PICTURES) column = cursor % 9;
        else column = cursor % 14;
    } else column = cursor % 7;
    if (column == 0) {
        PlaySfx(SOUND_ERROR);
        moved = 0;
    } else {
        CardListScreen.scroll[CardListData.active_list].cursor = cursor - 1;
        SetCardMotion(CARD_MOTION_COVER);
        ShowCardAtCursor();
        PlaySfx(SOUND_CURSOR);
        moved = 1;
    }
    return moved;
}
