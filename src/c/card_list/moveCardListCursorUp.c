#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B3230(void);
void F_080B8B58(u32);
void ShowCardAtCursor(void);
void PlaySfx(u32 id);

/* moves the cursor of the list shown up; 0 at the top */
s32 MoveCardListCursorUp(void) {
    if (CardListScreen.scroll[CardListData.unk_E188_15].cursor != 0) {
        CardListScreen.scroll[CardListData.unk_E188_15].cursor--;
    } else {
        if (CardListScreen.scroll[CardListData.unk_E188_15].top == 0) {
            PlaySfx(3);
            return 0;
        }
        CardListScreen.scroll[CardListData.unk_E188_15].top =
            (u16)(CardListScreen.scroll[CardListData.unk_E188_15].top - 1);
        F_080B3230();
    }
    F_080B8B58(2);
    ShowCardAtCursor();
    PlaySfx(0);
    return 1;
}
