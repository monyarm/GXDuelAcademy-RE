#include "global.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B3314(void);
void SetCardMotion(u32);
void ShowCardAtCursor(void);

/* moves the card list's cursor down, scrolling at the fifth row; 0 at the end of the list */
s32 MoveCardListCursorDown(void) {
    u16 count = CardListData.unk_0[CardListData.unk_E188_15]
                    .unk_12C0[CardListData.unk_0[CardListData.unk_E188_15].unk_70C0_12];

    if (CardListScreen.scroll[CardListData.unk_E188_15].cursor <= 3u &&
        CardListScreen.scroll[CardListData.unk_E188_15].cursor < count - 1) {
        CardListScreen.scroll[CardListData.unk_E188_15].cursor++;
    } else {
        if (CardListScreen.scroll[CardListData.unk_E188_15].top >= count - 5) {
            PlaySfx(3);
            return 0;
        }
        CardListScreen.scroll[CardListData.unk_E188_15].top++;
        F_080B3314();
    }
    SetCardMotion(3);
    ShowCardAtCursor();
    PlaySfx(0);
    return 1;
}
