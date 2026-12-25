#include "global.h"
#include "game/bg.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/ScreenWork.h"
#include "structs/SpecialWin.h"
#include "structs/SysState.h"

extern const u8 ui_duel_number_glyphs_pal_token[], ui_duel_number_glyphs[], ui_duel_small_digits[],
    ui_duel_counters[], ui_duel_counter_boxes[];
extern const u8 *const duel_field_palettes[], *const room_frame_tiles_table[],
                                                  *const room_frame_palette_table[];
extern const u16 bg_duel_hud_map_0[], bg_duel_hud_map_1[];
void FadeScreenToBlack(void);
u16 GetRoomFrameTiles(void);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);
void LoadFieldLayout(void);
void DrawCursorCardInfo(u32 location);
void FixCursorInfo(u32 location, u32 on);
void DrawLifePoints(u32 player, u32 number);

/* everything the duel field shows besides the cards */
s32 LoadDuelField(void) {
    u16 *map;
    const u16 *src;
    u32 frame;
    s32 x, y;

    ClearSprites(&ScreenWork);
    SetTextCanvas(&SpecialWinScreen);
    FadeScreenToBlack();
    FastClearMemory(&VRAM, 0x2000);
    FastClearMemory(BG_MAP(8), 0x800);
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = BGCNT_PRIO(0) | BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(0);
    REG_BG1CNT = BGCNT_PRIO(1) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(1);
    REG_BG2CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(1) | BGCNT_SCREENBASE(2);
    REG_BG3CNT = BGCNT_PRIO(2) | BGCNT_CHARBASE(3) | BGCNT_SCREENBASE(3);
    LoadDataInWordChuncks(&PLTT, ui_duel_number_glyphs_pal_token, 7 * 32);
    LoadDataInWordChuncks(&OBJ_PLTT, ui_duel_number_glyphs_pal_token, 7 * 32);
    LoadDataInWordChuncks(BG_PALETTE(8), duel_field_palettes[DuelFieldState.mat], 32);
    FastClearMemory(BG_TILE_ADDRESS(3, 0), 64);
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 2), ui_duel_number_glyphs, 0x7C0);
    frame = GetRoomFrameTiles();
    LoadDataInWordChuncks(BG_TILE_ADDRESS(3, 0x40), room_frame_tiles_table[frame], 0x1000);
    LoadDataInWordChuncks(BG_PALETTE(9), room_frame_palette_table[frame], 32);
    DRAW_SCREEN_MAP((u16 *)&VRAM, bg_duel_hud_map_0, 20, +1)
    DRAW_SCREEN_MAP((u16 *)BG_MAP(3), bg_duel_hud_map_1, 20, )
    LoadTiles2D(OBJ_TILE_ADDRESS(0x12), ui_duel_small_digits, 10, 1);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x1C), ui_duel_counters, 4, 10);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x10C), ui_duel_counters + 40 * 32, 4, 2);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x110), ui_duel_counters + 48 * 32, 4, 2);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x114), ui_duel_counters + 56 * 32, 4, 2);
    CopyTilesToObjColumns(OBJ_TILE_ADDRESS(0x32), ui_duel_counters + 64 * 32, 1, 2, 4);
    LoadTiles2D(OBJ_TILE_ADDRESS(0xB8), ui_duel_counter_boxes, 4, 4);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x13B), ui_duel_counter_boxes + 16 * 32, 1, 1);
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x138), ui_duel_counters + 65 * 32, 32);
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(0x139), ui_duel_counters + 69 * 32, 32);
    LoadFieldLayout();
    DuelFieldState.shown = 1;
    DuelFieldState.flags &= FIELD_TIME_WARNING | FIELD_TIME_WARNING_OPPONENT;
    if (DuelState.info_fixed) {
        DuelFieldState.flags |= FIELD_INFO_CLEARED;
        DrawCursorCardInfo(DuelFieldState.info_card);
        FixCursorInfo(DuelFieldState.info_card, 1);
    }
    DrawLifePoints(0, Duelist[0].life_points);
    DrawLifePoints(1, Duelist[1].life_points);
    DuelFieldState.step = 0;
    return 1;
}
