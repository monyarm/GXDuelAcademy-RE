#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"
#include "structs/TrunkScreen.h"

extern u8 CardListSprites[];
s32 FadeOutDuelCardList(void);
u16 GetCardListCard(u16 list, u32 entry);
void OpenCardDetailScreen(u16 card, u16 a, void *b, void *text_canvas);
void SetCardMotion(enum CardMotion);
u16 RunCardDetailScreen(void);
void SetListRowHBlank(u16 on, u16 name_width);
void LoadBanlistScreen(void);
s32 FadeInDuelCardList(void);
void DrawTrunkSprites(void);

/* then comes back */
void ShowTrunkCardDetail(void) {
    struct CardListData *data = &CardListData;

    switch (TrunkScreen.box_step) {
        case 0:
            if (CardListScreen.card_motion > CARD_MOTION_SHOWN) return;
            CardListScreen.rows_blended = 0;
            if (!FadeOutDuelCardList()) return;
            REG_IME = 0;
            REG_IE &= ~IE_HBLANK;
            REG_IME = 1;
            OpenCardDetailScreen(GetCardListCard(0, data->lists[0].chosen), 0, CardListSprites, &ScreenWork);
            SetCardMotion(CARD_MOTION_HIDDEN);
            TrunkScreen.detail_shown = 1;
            TrunkScreen.box_step = 2;
            break;
        case 2:
            if (RunCardDetailScreen()) {
                if (CardListScreen.name_scrolls) SetListRowHBlank(1, CardListScreen.name_width);
                LoadBanlistScreen();
                SetCardMotion(CARD_MOTION_HIDDEN);
                TrunkScreen.box_step = 3;
            }
            break;
        case 3:
            if (FadeInDuelCardList()) {
                SetCardMotion(CARD_MOTION_ENTER);
                TrunkScreen.box_step = 0;
                TrunkScreen.detail_shown = 0;
                TrunkScreen.step = LIST_MODE_CARDS;
            } else {
                DrawTrunkSprites();
            }
            break;
    }
}
