#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

void DrawNameAtListBottom(void);
void SetCardMotion(enum CardMotion);
void ShowCardAtCursor(void);

/* moves the card list's cursor down, scrolling at the fifth row; 0 at the end of the list */
s32 MoveCardListCursorDown(void) {
    u16 count = CardListData.lists[CardListData.active_list]
                    .group_counts[CardListData.lists[CardListData.active_list].group];

    if (CardListScreen.scroll[CardListData.active_list].cursor <= 3u &&
        CardListScreen.scroll[CardListData.active_list].cursor < count - 1) {
        CardListScreen.scroll[CardListData.active_list].cursor++;
    } else {
        if (CardListScreen.scroll[CardListData.active_list].top >= count - 5) {
            PlaySfx(SOUND_ERROR);
            return 0;
        }
        CardListScreen.scroll[CardListData.active_list].top++;
        DrawNameAtListBottom();
    }
    SetCardMotion(CARD_MOTION_UNCOVER);
    ShowCardAtCursor();
    PlaySfx(SOUND_CURSOR);
    return 1;
}
