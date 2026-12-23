#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"
#include "structs/TrunkScreen.h"

extern u8 UnkRam_0203B0C0[];
s32 F_080C0A30(void);
u16 GetCardListCard(u16 list, u32 entry);
void OpenCardDetailScreen(u16 card, u16 a, void *b, void *text_canvas);
void F_080B8B58(u32);
u16 RunCardDetailScreen(void);
void F_080AF4E8(u16 on, u16 kind);
void LoadBanlistScreen(void);
s32 F_080C0974(void);
void DrawTrunkSprites(void);

/* shows the details of the trunk's chosen card and comes back */
void ShowTrunkCardDetail(void) {
    struct CardListData *data = &CardListData;

    switch (TrunkScreen.box_step) {
        case 0:
            if (CardListScreen.unk_18DE > 1) return;
            CardListScreen.unk_1818_0 = 0;
            if (!F_080C0A30()) return;
            REG_IME = 0;
            REG_IE &= ~2;
            REG_IME = 1;
            OpenCardDetailScreen(GetCardListCard(0, data->unk_0[0].unk_70C0_0), 0, UnkRam_0203B0C0,
                                 &ScreenWork);
            F_080B8B58(0);
            TrunkScreen.detail_shown = 1;
            TrunkScreen.box_step = 2;
            break;
        case 2:
            if (RunCardDetailScreen()) {
                if (CardListScreen.unk_18D8_0) F_080AF4E8(1, CardListScreen.unk_18DA);
                LoadBanlistScreen();
                F_080B8B58(0);
                TrunkScreen.box_step = 3;
            }
            break;
        case 3:
            if (F_080C0974()) {
                F_080B8B58(5);
                TrunkScreen.box_step = 0;
                TrunkScreen.detail_shown = 0;
                TrunkScreen.step = 0;
            } else {
                DrawTrunkSprites();
            }
            break;
    }
}
