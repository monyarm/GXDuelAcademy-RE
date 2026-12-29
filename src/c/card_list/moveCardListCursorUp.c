#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawNameAtListTop(void);
void SetCardMotion(enum CardMotion);
void ShowCardAtCursor(void);
void PlaySfx(enum Sound id);

/* 0 at the top */
s32 MoveCardListCursorUp(void) {
    if (CardListScreen.scroll[CardListData.active_list].cursor != 0) {
        CardListScreen.scroll[CardListData.active_list].cursor--;
    } else {
        if (CardListScreen.scroll[CardListData.active_list].top == 0) {
            PlaySfx(SOUND_ERROR);
            return 0;
        }
        CardListScreen.scroll[CardListData.active_list].top--;
        DrawNameAtListTop();
    }
    SetCardMotion(CARD_MOTION_COVER);
    ShowCardAtCursor();
    PlaySfx(SOUND_CURSOR);
    return 1;
}
