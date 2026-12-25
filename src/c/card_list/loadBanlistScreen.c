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
void CardListVCount(void);
void LoadCardListTextColors(void);
void LoadCardStatIcons(void);
void LoadDeckInfoSprites(void);
void LoadListCornerTiles(u32);
void CopyPdaMap(u16 screen);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void F_080C1508(u16 all);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawCopiesOfRow(u16 row);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(u32);
void CopyCardListMaps(void);

void LoadBanlistScreen(void) {
    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    BgResetOffsets();
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[1] = (u32)CardListVCount;
    REG_IME = 1;
    SetTextCanvas(&ScreenWork);
    ClearSprites(UnkRam_0203B0C0);
    LoadCardListTextColors();
    LoadCardStatIcons();
    LoadDeckInfoSprites();
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG3CNT = 7;
    REG_BG2CNT = 0x10A;
    REG_BG0CNT = 0x209;
    LoadListCornerTiles(11);
    LoadDataInWordChuncks((u8 *)&VRAM + 0x4000, bg_pda, 0x2000);
    LoadDataInWordChuncks((u16 *)&PLTT + 16, bg_pda_pal_0, 128);
    CopyPdaMap(CardListData.lists[0].group);
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
    else ShowFirstListNames();
    F_080C1508(1);
    if (CardListData.lists[0].group_counts[CardListData.lists[0].group]) {
        struct CardListEntry *entry = &CardListData.lists[0].entries[CardListData.lists[0].chosen];

        DrawChosenCardInfo(entry);
        DrawCopiesOfRow(CardListData.lists[0].chosen);
        LoadChosenCardPicture(entry);
        SetCardMotion(CARD_MOTION_ENTER);
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
    REG_DISPCNT = 0x1D00;
}
