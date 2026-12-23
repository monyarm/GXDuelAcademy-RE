#include "global.h"
#include "audio_ids.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void F_080B8B58(u32);
void ShowCardAtCursor(void);
void PlaySfx(u32);

/* the left key in the card list: 0 if the cursor is in the first column */
s32 MoveCardListCursorLeft(void) {
    s32 cursor = CardListScreen.scroll[CardListData.unk_E188_15].cursor;
    u16 column;
    s32 moved;

    if (CardListScreen.unk_180C_1 != 1) {
        if (CardListScreen.unk_180C_1 == 3) column = cursor % 9;
        else column = cursor % 14;
    } else column = cursor % 7;
    if (column == 0) {
        PlaySfx(SOUND_ERROR);
        moved = 0;
    } else {
        CardListScreen.scroll[CardListData.unk_E188_15].cursor = cursor - 1;
        F_080B8B58(2);
        ShowCardAtCursor();
        PlaySfx(SOUND_CURSOR);
        moved = 1;
    }
    return moved;
}
