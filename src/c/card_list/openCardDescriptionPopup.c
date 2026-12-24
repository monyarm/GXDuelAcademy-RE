#include "global.h"
#include "game/bg.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void SetCardMotion(u32);
void F_080B6898(void);
void DrawCardDescriptionPopup(struct CardListEntry *entry);

/* opens the box with the chosen card's text: clears it, draws it and lets F_080B6898 move it in; returns 1 at the end */
s32 OpenCardDescriptionPopup(void) {
    switch (CardListScreen.box_step) {
        case 0:
            SetCardMotion(4);
            CardListScreen.mode = LIST_MODE_DESCRIPTION;
            CardListQueue.box_moving = 1;
            CardListScreen.box_step++;
            CardListScreen.box_frame = 0;
            CardListScreen.popup_darkness = 0;
            CardListScreen.popup_shown = 0;
            CardListScreen.unk_18E4_0 = 0;
            REG_WIN0H = 240;
            REG_WIN0V = 112;
            REG_WININ = 63;
            REG_WINOUT = 31;
            REG_DISPCNT |= DISPCNT_WIN0;
            FastClearMemory(CardListScreen.bg_maps[2], 0x380);
            FastClearMemory((u8 *)&VRAM + 0x1000, 0x380);
            CardListScreen.rows_blended = 0;
            SysState.vblank_callback = F_080B6898;
            DrawCardDescriptionPopup(&CardListData.lists[CardListData.active_list]
                                          .entries[CardListData.lists[CardListData.active_list].chosen]);
            break;
        case 1:
        case 2:
        case 3:
            if (SysState.vblank_callback == NULL) SysState.vblank_callback = F_080B6898;
            break;
        case 4:
            CardListQueue.box_moving = 0;
            CardListScreen.box_step = 0;
            CardListScreen.box_frame = 0;
            return 1;
    }
    return 0;
}
