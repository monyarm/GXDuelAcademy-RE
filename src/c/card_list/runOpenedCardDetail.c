#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/TextState.h"

extern u8 ScreenTextCanvas[], PasswordTextCanvas[];
s32 FadeOutOpenedPack(void);
s32 FadeInOpenedPack(void);
u16 RunCardDetailScreen(void);
u16 GetCardListCard(u32 list, u32 entry);
void OpenCardDetailScreen(u16 card, u16 frames_left, void *sprites, void *text_canvas);
void SetCardMotion(u32);
void LoadOpenedCardListGraphics(void);
void DarkenOtherRows(void);
void SetListRowHBlank(u16 on, u16 width);
void DrawPackOpeningList(void);

/* shows the chosen card of an opened pack, and returns to the list */
void RunOpenedCardDetail(void) {
    struct CardListData *data = &CardListData;

    switch (PackOpening.card_action_step) {
        case 0:
            if (CardListScreen.card_motion > 1) return;
            CardListScreen.rows_blended = 0;
            if (!FadeOutOpenedPack()) return;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            OpenCardDetailScreen(GetCardListCard(0, data->lists[0].chosen), 0, ScreenTextCanvas,
                                 PasswordTextCanvas);
            SetCardMotion(CARD_MOTION_HIDDEN);
            PackOpening.settings_open = 1;
            PackOpening.card_action_step = 2;
            break;
        case 2:
            if (!RunCardDetailScreen()) return;
            if (CardListScreen.name_scrolls) SetListRowHBlank(1, CardListScreen.name_width);
            LoadOpenedCardListGraphics();
            SetCardMotion(CARD_MOTION_HIDDEN);
            PackOpening.card_action_step = 3;
            break;
        case 3:
            if (FadeInOpenedPack()) {
                DarkenOtherRows();
                CardListScreen.rows_blended = 1;
                SetCardMotion(CARD_MOTION_ENTER);
                PackOpening.card_action_step = 0;
                PackOpening.settings_open = 0;
                PackOpening.mode = LIST_MODE_CARDS;
            } else {
                DrawPackOpeningList();
            }
            break;
    }
}
