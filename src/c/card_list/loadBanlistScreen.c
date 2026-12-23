#include "global.h"
#include "structs/CardListData.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/screen.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 UnkRam_0203B0C0[];
extern const u8 bg_pda[];
extern const u16 bg_pda_pal_0[];
void FadeScreenToBlack(void);
void BgResetOffsets(void);
void SetTextCanvas(void *canvas);
void ClearSprites(void *buffer);
void F_080AF5D8(void);
void F_080B8B14(void);
void F_080AD6D4(void);
void F_080C140C(void);
void F_080AD53C(u32);
void F_080C13CC(u16 screen);
void F_080AE6A0(void);
void F_080B3150(void);
void F_080C1508(u16 all);
void F_080AF904(struct CardListEntry *entry);
void F_080C1654(u16 row);
void CardDisplayRenderer(struct CardListEntry *entry);
void F_080B8B58(u32);
void F_080AD820(void);

/* shows the PDA's list of forbidden and limited cards */
void LoadBanlistScreen(void) {
    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    BgResetOffsets();
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[1] = (u32)F_080AF5D8;
    REG_IME = 1;
    SetTextCanvas(&ScreenWork);
    ClearSprites(UnkRam_0203B0C0);
    F_080B8B14();
    F_080AD6D4();
    F_080C140C();
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG3CNT = 7;
    REG_BG2CNT = 0x10A;
    REG_BG0CNT = 0x209;
    F_080AD53C(11);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4000, bg_pda, 0x2000);
    LoadDataInWordChuncks((u16 *)&PLTT + 16, bg_pda_pal_0, 128);
    F_080C13CC(CardListData.unk_0[0].unk_70C0_12);
    if (CardListScreen.scroll[0].unk_0_5) F_080AE6A0();
    else F_080B3150();
    F_080C1508(1);
    if (CardListData.unk_0[0].unk_12C0[CardListData.unk_0[0].unk_70C0_12]) {
        struct CardListEntry *entry = &CardListData.unk_0[0].entries[CardListData.unk_0[0].unk_70C0_0];

        F_080AF904(entry);
        F_080C1654(CardListData.unk_0[0].unk_70C0_0);
        CardDisplayRenderer(entry);
        F_080B8B58(5);
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = F_080AD820;
    REG_DISPCNT = 0x1D00;
}
