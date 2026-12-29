#include "global.h"
#include "audio_ids.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawFirstListPictures(void);
void DrawSecondListPictures(void);
void SetCardMotion(enum CardMotion motion);
void ShowCardAtCursor(void);
void PlaySfx(enum Sound id);

/* a row down in a list shown as pictures, in the last one to its last card; 0 at that */
s32 MovePictureCursorDown(void) {
    s32 cursor = ACTIVE_SCROLL.cursor;
    s32 top, at, count;
    u16 row = CARDS_PER_ROW; /* not used: the original loads the view for it */

    row = cursor / CARDS_PER_ROW;
    top = ACTIVE_SCROLL.top;
    at = cursor + top;
    count = ACTIVE_GROUP_COUNT;

    if (at < count - CARDS_PER_ROW) {
        if (row < 4) {
            ACTIVE_SCROLL.cursor = cursor + CARDS_PER_ROW;
        } else {
            ACTIVE_SCROLL.top = top + CARDS_PER_ROW;
            if (CardListData.active_list == 1) DrawSecondListPictures();
            else DrawFirstListPictures();
        }
    } else if (at < count - 1) {
        if (row > 3 && top + CARDS_PER_ROW * 5 < count) {
            u16 next;

            next = top + CARDS_PER_ROW;
            top = next;
            ACTIVE_SCROLL.top = top;
            ACTIVE_SCROLL.cursor = count - (top + 1);
            if (CardListData.active_list == 1) DrawSecondListPictures();
            else DrawFirstListPictures();
        } else {
            ACTIVE_SCROLL.cursor = count - (top + 1);
        }
    } else {
        PlaySfx(SOUND_ERROR);
        return 0;
    }
    SetCardMotion(CARD_MOTION_UNCOVER);
    ShowCardAtCursor();
    PlaySfx(SOUND_CURSOR);
    return 1;
}
