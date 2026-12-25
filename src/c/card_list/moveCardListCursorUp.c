#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawNameAtListTop(void);
void SetCardMotion(u32);
void ShowCardAtCursor(void);
void PlaySfx(u32 id);

/* 0 at the top */
s32 MoveCardListCursorUp(void) {
    if (CardListScreen.scroll[CardListData.active_list].cursor != 0) {
        CardListScreen.scroll[CardListData.active_list].cursor--;
    } else {
        if (CardListScreen.scroll[CardListData.active_list].top == 0) {
            PlaySfx(3);
            return 0;
        }
        CardListScreen.scroll[CardListData.active_list].top--;
        DrawNameAtListTop();
    }
    SetCardMotion(CARD_MOTION_COVER);
    ShowCardAtCursor();
    PlaySfx(0);
    return 1;
}
