#include "global.h"
#include "sheets.h"
#include "structs/CardListData.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/screen.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 CardListSprites[];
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
void DrawBanlistHeaders(u16 all);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawCopiesOfRow(u16 row);
void LoadChosenCardPicture(struct CardListEntry *entry);
void SetCardMotion(enum CardMotion);
void CopyCardListMaps(void);

void LoadBanlistScreen(void) {
    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    BgResetOffsets();
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[IRQ_HBLANK] = (u32)CardListVCount;
    REG_IME = 1;
    SetTextCanvas(&ScreenWork);
    ClearSprites(CardListSprites);
    LoadCardListTextColors();
    LoadCardStatIcons();
    LoadDeckInfoSprites();
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(1);
    REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2);
    LoadListCornerTiles(11);
    LOAD_TILES(BG_TILE_ADDRESS(1, 0), bg_pda);
    LOAD_PALETTES(BG_PALETTE(1), bg_pda_pal_0, 4);
    CopyPdaMap(CardListData.lists[0].group);
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
    else ShowFirstListNames();
    DrawBanlistHeaders(1);
    if (CardListData.lists[0].group_counts[CardListData.lists[0].group]) {
        struct CardListEntry *entry = &CardListData.lists[0].entries[CardListData.lists[0].chosen];

        DrawChosenCardInfo(entry);
        DrawCopiesOfRow(CardListData.lists[0].chosen);
        LoadChosenCardPicture(entry);
        SetCardMotion(CARD_MOTION_ENTER);
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
}
