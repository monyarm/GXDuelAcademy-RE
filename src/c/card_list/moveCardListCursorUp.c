#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B3230(void);
void SetCardMotion(u32);
void ShowCardAtCursor(void);
void PlaySfx(u32 id);

/* 0 at the top */
s32 MoveCardListCursorUp(void) {
    if (CardListScreen.scroll[CardListData.unk_E188_15].cursor != 0) {
        CardListScreen.scroll[CardListData.unk_E188_15].cursor--;
    } else {
        if (CardListScreen.scroll[CardListData.unk_E188_15].top == 0) {
            PlaySfx(3);
            return 0;
        }
        CardListScreen.scroll[CardListData.unk_E188_15].top--;
        F_080B3230();
    }
    SetCardMotion(2);
    ShowCardAtCursor();
    PlaySfx(0);
    return 1;
}
