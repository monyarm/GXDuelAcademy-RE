#include "global.h"
#include "game/card_list.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

void CopyPopupPictureRow(u32 row, struct CardListEntry *entry);
void *RenderCardFieldSprite(struct CardListEntry *entry);
u32 GetCardListCard(u32 list, u32 entry);
void LoadDataInWordChuncks(void *dst, const void *src, u32 size);
void SetPopupBlend(s32 level);
void SetPopupDarkness(s32 level);
extern const u16 card_palettes[][64];

/* from box_step 1 on: the card's picture a row a frame, the palette of the card's picture, the fade in */
void RunPopupOpening(void) {
    switch (CardListScreen.box_step) {
        case 1:
            if (CardListScreen.box_frame <= 9u) {
                CopyPopupPictureRow(CardListScreen.box_frame++,
                                    &CardListData.lists[CardListData.active_list]
                                         .entries[CardListData.lists[CardListData.active_list].chosen]);
            } else if (CardListScreen.card_motion <= CARD_MOTION_SHOWN) {
                const void *palette;

                if (CardListData.screen == LIST_SCREEN_DUEL)
                    palette = RenderCardFieldSprite(
                        &CardListData.lists[CardListData.active_list]
                             .entries[CardListData.lists[CardListData.active_list].chosen]);
                else
                    palette = card_palettes[GetCardListCard(
                        CardListData.active_list, CardListData.lists[CardListData.active_list].chosen)];
                LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, palette, 128);
                CardListScreen.text_line = 0;
                CardListScreen.popup_shown = 1;
                CardListScreen.box_step++;
                CardListScreen.box_frame = 0;
            }
            break;
        case 2:
            if (++CardListScreen.box_frame <= 4) {
                SetPopupBlend(CardListScreen.box_frame);
            } else {
                CardListScreen.box_frame = 0;
                CardListScreen.box_step++;
            }
            break;
        case 3:
            if (++CardListScreen.box_frame <= 3) {
                SetPopupDarkness(CardListScreen.box_frame);
            } else {
                SetPopupDarkness(3);
                CardListScreen.box_frame = 0;
                CardListScreen.box_step++;
                SysState.vblank_callback = NULL;
            }
            break;
    }
}
