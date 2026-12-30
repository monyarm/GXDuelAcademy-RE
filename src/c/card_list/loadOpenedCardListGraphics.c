#include "global.h"
#include "game/bg.h"
#include "game/irq.h"
#include "game/screen.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/PackOpening.h"
#include "structs/SysState.h"

extern u8 PasswordTextCanvas[], ScreenTextCanvas[];
void *SetTextCanvas(void *pixels);
void BgResetOffsets(void);
void FadeScreenToBlack(void);
void ClearSprites(void *map);
void CardListVCount(void);
void LoadCardListTextColors(void);
void LoadDeckSlotBlink(void);
void LoadPackListSprites(void);
void LoadListCornerTiles(u32);
void LoadDeckScreenBackground(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void DrawPackListTitle(u32 pack);
void RenderCardPackTiles(u32 pack);
void MapPackCardPicture(u32);
void DrawSortIcon(void);
void LoadListButton(u32, u32 group);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawCountOfRow(u32 row);
void LoadChosenCardPicture(struct CardListEntry *entry);
void CopyCardListMaps(void);

/* the list of the cards that came out of the packs */
void LoadOpenedCardListGraphics(void) {
    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x10000);
    FastClearMemory(&OAM, sizeof(OAM));
    BgResetOffsets();
    REG_IME = 0;
    REG_IE &= ~IE_HBLANK;
    IrqHandlerTable[IRQ_HBLANK] = (u32)CardListVCount;
    REG_IME = 1;
    SetTextCanvas(PasswordTextCanvas);
    ClearSprites(ScreenTextCanvas);
    LoadCardListTextColors();
    LoadDeckSlotBlink();
    LoadPackListSprites();
    REG_DISPCNT = 0;
    SysState.gfx_flags = GFX_SPRITES;
    REG_BG3CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(1);
    REG_BG1CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(2) | BGCNT_8BPP | BGCNT_SCREENBASE(3);
    REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2);
    LoadListCornerTiles(1);
    LoadDeckScreenBackground();
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
    else ShowFirstListNames();
    DrawPackListTitle(PackOpening.pack);
    REG_BG1VOFS = 217;
    REG_BG1HOFS = 244 - PackOpening.scroll_x;
    RenderCardPackTiles(PackOpening.pack);
    MapPackCardPicture(1);
    DrawSortIcon();
    if (PackOpening.mode == LIST_MODE_GROUPS) {
        LoadListButton(0, CardListData.lists[CardListData.active_list].group);
    } else {
        struct CardListEntry *entry = &CardListData.lists[CardListData.active_list]
                                           .entries[CardListData.lists[CardListData.active_list].chosen];

        DrawChosenCardInfo(entry);
        DrawCountOfRow(CardListData.lists[0].chosen);
        LoadChosenCardPicture(entry);
    }
    if (SysState.vblank_callback == NULL) SysState.vblank_callback = CopyCardListMaps;
    REG_DISPCNT = DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
}
