#include "global.h"
#include "structs/ObjAnime.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "game/save.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/CardTrade.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

extern u8 UnkRam_0203B0C0[];
extern const u8 ui_system_debug_font_pal[], bg_gray_panels_pal_0[], bg_gray_panels[];
extern const u16 bg_gray_panels_map_0[], bg_gray_panels_map_1[];
extern const u8 ui_cursor_arrows_pal[], ui_cursor_arrows[], ui_cursor_arrows_layout[];
void ClearSprites(void *sprites);
void FadeScreenToBlack(void);
void BgResetOffsets(void);
void ShowTradeCard(u16 card);

#define COPY_PANELS()                                     \
    for (y = 0; y < 20; y++) {                            \
        for (x = 0; x < 30; x++) {                        \
            if (*src & SCREEN_ID_MASK) map[x] = *src + 1; \
            src++;                                        \
        }                                                 \
        map += 32;                                        \
    }
#define PUT_TEXT_CELLS(width)                                   \
    for (y = 0; y < 2; y++) {                                   \
        for (x = 0; x < (width); x++) map[x] = tile++ | 0x2000; \
        map += 32;                                              \
    }

/* `traded`: after the trade, with the received card */
void LoadCardTradeScreen(u16 traded) {
    u16 card = traded ? CardTrade.received_card : CardTrade.card;
    struct ObjAnime *sprite;
    s32 x, y;
    u16 *map;
    const u16 *src;
    u16 tile;

    ClearSprites(UnkRam_0203B0C0);
    SetTextCanvas(&ScreenWork);
    FadeScreenToBlack();
    BgResetOffsets();
    FastClearMemory(&VRAM, 0x4000);
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(2);
    REG_BG3CNT = BGCNT_PRIO(3) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(3);
    LoadDataInWordChuncks(BG_PALETTE(2), ui_system_debug_font_pal, 32);
    map = BG_COLOR(40);
    *map = 0;
    LoadDataInWordChuncks(&PLTT, bg_gray_panels_pal_0, 32);
    LoadDataInWordChuncks(BG_PALETTE(1), bg_gray_panels_pal_0 + (SaveData.player.dorm + 1) * 32, 32);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(1, 2), bg_gray_panels, 168 * 32);
    map = (u16 *)BG_MAP(3);
    src = bg_gray_panels_map_0;
    COPY_PANELS();
    LoadDataInWordChuncks(OBJ_PALETTE(1), ui_system_debug_font_pal, 32);
    map = OBJ_COLOR(24);
    *map = 0;
    map -= 17;
    *map = 0x1CE7;
    LoadDataInWordChuncks(OBJ_PALETTE(2), ui_cursor_arrows_pal, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x20), ui_cursor_arrows, 16, 2);
    sprite = &CardTrade.cursor;
    ObjAnimeInit(sprite, ui_cursor_arrows_layout, OBJ_TILE_PALETTE(0x20, 2), 1);
    sprite->tiles_2d = 1;
    sprite = &CardTrade.signal;
    ObjAnimeInit(sprite, ui_cursor_arrows_layout, OBJ_TILE_PALETTE(0x20, 2), 1);
    sprite->tiles_2d = 1;
    map = BG_MAP_CELL(0, 4, 0);
    tile = 208;
    PUT_TEXT_CELLS(25);
    InitTextCanvas(25, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    DrawText(2, 3, 0x2008, str_trade_card);
    DrawText(2, 3, 7, str_trade_card);
    CopyTextToBg(BG_TILE_ADDRESS(1, 0xD0), 0);
    CardTrade.signal_shown = 0;
    if (card) {
        CardTrade.signal_shown = 1;
        map = OBJ_COLOR(7);
        *map = 0x7FFF;
        map = (u16 *)BG_MAP(2);
        src = bg_gray_panels_map_1;
        COPY_PANELS();
        map = BG_MAP_CELL(0, 5, 4);
        tile = 0x102;
        PUT_TEXT_CELLS(15);
        InitTextCanvas(15, 2);
        DrawText(2, 3, 0x2008, traded ? str_traded_cards : str_selected_cards);
        DrawText(2, 3, 7, traded ? str_traded_cards : str_selected_cards);
        CopyTextToBg(BG_TILE_ADDRESS(1, 0x102), 0);
        ShowTradeCard(card);
    }
    InitTextCanvasWrap(23, 4, 1, 2);
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    DrawText(2, 5, 0x2008, traded ? str_card_details : str_select_card_2);
    DrawText(2, 5, 7, traded ? str_card_details : str_select_card_2);
    DrawText(2, 21, 0x2008, traded ? str_end_trade : str_start_trade);
    DrawText(2, 21, 7, traded ? str_end_trade : str_start_trade);
    CopyTextToObj(OBJ_TILE_ADDRESS(0x60), 0);
    InitTextCanvasWrap(26, 4, 1, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(2, 3, 0x2008, str_transmitting);
    DrawText(2, 3, 7, str_transmitting);
    DrawText(2, 19, 0x2008, str_transmission_error);
    DrawText(2, 19, 7, str_transmission_error);
    CopyTextToObj(OBJ_TILE_ADDRESS(0x1E0), 0);
    InitTextCanvasWrap(26, 8, 1, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawText(2, 3, 0x2008, str_check_game_link_cable_connection);
    DrawText(2, 3, 7, str_check_game_link_cable_connection);
    DrawText(2, 35, 0x2008, str_cannot_hold_more_copies);
    DrawText(2, 35, 7, str_cannot_hold_more_copies);
    CopyTextToObj(OBJ_TILE_ADDRESS(0x260), 0);
    *(u16 *)&REG_DISPCNT |= (DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ);
}
