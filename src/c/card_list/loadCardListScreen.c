#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "game/screen.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 UnkRam_0203B0C0[];
extern const u8 bg_deck_edit[];
extern const u16 bg_deck_edit_palettes[][48]; /* by dorm */
void FadeScreenToBlack(void);
void BgResetOffsets(void);
void SetTextCanvas(void *canvas);
void ClearSprites(void *buffer);
void CardListVCount(void);
void LoadCardListTextColors(void);
void LoadCardStatIcons(void);
void LoadCardListSprites(void);
void LoadListCornerTiles(u32);
void LoadDeckEditBackground(void);
void DrawListTitles(void);
void DrawSortIcon(void);
void DrawFirstListPictures(void);
void ShowFirstListNames(void);
void DrawSecondListPictures(void);
void ShowSecondListNames(void);
void LoadListButton(u32, u32 group);
void DrawChosenCardInfo(struct CardListEntry *entry);
void DrawChosenCardCounts(u32 list, u32 entry);
void LoadChosenCardPicture(struct CardListEntry *entry);

void LoadCardListScreen(void) {
    FadeScreenToBlack();
    CardListScreen.rows_blended = 0;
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
    LoadCardListSprites();
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(1);
    REG_BG0CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(2) | BGCNT_SCREENBASE(2);
    LoadListCornerTiles(11);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 0), bg_deck_edit, 0x2000);
    LoadDataInWordChuncks(BG_PALETTE(1), bg_deck_edit_palettes[CardListScreen.unk_1903_0], 96);
    LoadDeckEditBackground();
    DrawListTitles();
    if (CardListScreen.scroll[0].as_pictures) DrawFirstListPictures();
    else ShowFirstListNames();
    if (CardListData.screen == LIST_SCREEN_DECK_EDITOR ||
        CardListData.screen == LIST_SCREEN_SIDE_DECK_EDITOR) {
        if (CardListScreen.scroll[1].as_pictures) DrawSecondListPictures();
        else ShowSecondListNames();
    }
    DrawSortIcon();
    if (CardListScreen.mode == LIST_MODE_GROUPS) {
        LoadListButton(0, CardListData.lists[CardListData.active_list].group);
    } else {
        struct CardListEntry *entry = &CardListData.lists[CardListData.active_list]
                                           .entries[CardListData.lists[CardListData.active_list].chosen];

        DrawChosenCardInfo(entry);
        DrawChosenCardCounts(CardListData.active_list, CardListData.lists[CardListData.active_list].chosen);
        LoadChosenCardPicture(entry);
    }
    REG_DISPCNT |= DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
}
