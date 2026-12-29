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

/* a row up in a list shown as pictures; 0 in the first one */
s32 MovePictureCursorUp(void) {
    s32 cursor = ACTIVE_SCROLL.cursor;
    s32 top;
    u16 row = CARDS_PER_ROW; /* not used: the original loads the view for it */

    row = cursor / CARDS_PER_ROW;
    top = ACTIVE_SCROLL.top;

    if (row != 0) {
        ACTIVE_SCROLL.cursor = cursor - CARDS_PER_ROW;
    } else if (top != 0) {
        if (top < CARDS_PER_ROW) {
            ACTIVE_SCROLL.top = 0;
            ACTIVE_SCROLL.cursor = 0;
        } else {
            ACTIVE_SCROLL.top = top - CARDS_PER_ROW;
        }
        if (CardListData.active_list == 1) DrawSecondListPictures();
        else DrawFirstListPictures();
    } else {
        PlaySfx(SOUND_ERROR);
        return 0;
    }
    SetCardMotion(CARD_MOTION_COVER);
    ShowCardAtCursor();
    PlaySfx(SOUND_CURSOR);
    return 1;
}
