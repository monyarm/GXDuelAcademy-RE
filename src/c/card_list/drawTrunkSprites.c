#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"
#include "structs/TrunkScreen.h"

void PulsePaletteColor(u32, u32, u32);
void DrawListScrollPointer(u32 entry, u32 count);
void DrawPopupSprites(void);
void AnimateChosenCard(void);
void DrawListScrollBar(void);
void DrawTrunkGroupIcons(void);
void DrawRowCopyCounts(void);
void DrawListCursorBar(u32 cursor);

/* the scroll bar or a box, and the cursor while nothing else has the keys */
void DrawTrunkSprites(void) {
    s32 cursor_shown = 0;

    PulsePaletteColor(1, 10, SysState.vblank_count >> 2);
    switch (TrunkScreen.step) {
        case 0:
        case 2:
            if (!TrunkScreen.small_deck_box) cursor_shown = 1;
            break;
        case 8:
            DrawListScrollPointer(CardListScreen.scroll_bar_entry,
                                  CardListData.lists[0].group_counts[CardListData.lists[0].group]);
            break;
        case 7:
            if (CardListScreen.popup_shown) DrawPopupSprites();
            break;
    }
    AnimateChosenCard();
    DrawListScrollBar();
    DrawTrunkGroupIcons();
    DrawRowCopyCounts();
    if (cursor_shown) DrawListCursorBar(CardListScreen.scroll[CardListData.active_list].cursor);
}
