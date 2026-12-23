#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B8B58(u32);
void ShowCardAtCursor(void);
void PlaySfx(u32 id);

/* moves the cursor of the list shown one column on; 0 at the end of the row */
s32 MoveCardListCursorRight(void) {
    s32 cursor = CardListScreen.scroll[CardListData.unk_E188_15].cursor;
    s32 column;

    if (CardListScreen.unk_180C_1 != 1) {
        if (CardListScreen.unk_180C_1 == 3) column = (u16)(cursor % 9);
        else column = (u16)(cursor % 14);
    } else {
        column = (u16)(cursor % 7);
    }
    if (CardListScreen.unk_180C_1 != 1) {
        if (CardListScreen.unk_180C_1 == 3) {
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
    CardListScreen.scroll[CardListData.unk_E188_15].cursor = cursor + 1;
    F_080B8B58(3);
    ShowCardAtCursor();
    PlaySfx(0);
    return 1;
end:
    PlaySfx(3);
    return 0;
}
