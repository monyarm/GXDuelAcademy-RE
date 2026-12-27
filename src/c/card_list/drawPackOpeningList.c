#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

void PulsePaletteColor(u16 palette, u16 color, u16 time);
void UpdateDeckSlotBlink(void);
void DrawChosenColumnName(void);
void DrawListScrollPointer(u16 entry, u16 count);
void DrawPopupSprites(void);
void F_080B86A8(u32);
void DrawColumnCounts(void);
void DrawCardListGroupIcon(void);
void F_080D51D8(void);
void AnimateChosenCard(void);
void DrawListScrollBar(void);
void DrawPackListCursorBar(u32 row);
void DrawPackListArrows(void);

void DrawPackOpeningList(void) {
    s32 arrows = 0, cursor = 0;

    PulsePaletteColor(1, 10, SysState.vblank_count / 4);
    UpdateDeckSlotBlink();
    switch (PackOpening.list_step) {
        case 1:
            DrawChosenColumnName();
            break;
        case 0:
        case 9:
            arrows = !PackOpening.single_pack;
        case 2:
            cursor = 1;
            break;
        case 8:
            DrawListScrollPointer(CardListScreen.scroll_bar_entry,
                                  CardListData.lists[0].group_counts[CardListData.lists[0].group]);
            break;
        case 7:
            if (CardListScreen.popup_shown) DrawPopupSprites();
            break;
    }
    F_080B86A8(PackOpening.list_step == 1);
    DrawColumnCounts();
    DrawCardListGroupIcon();
    F_080D51D8();
    AnimateChosenCard();
    DrawListScrollBar();
    if (cursor) DrawPackListCursorBar(CardListScreen.scroll[CardListData.active_list].cursor);
    if (arrows) DrawPackListArrows();
}
