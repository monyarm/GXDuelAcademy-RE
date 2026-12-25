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

/* draws the cells of a screen map that are not blank */
#define ADD_HUD_MAP(cells, screen_map, first_tile)          \
    map = cells;                                            \
    src = screen_map;                                       \
    for (y = 0; y < 20; y++) {                              \
        u16 *row = map;                                     \
                                                            \
        for (x = 0; x < 30; x++) {                          \
            u16 tile_bits = 0x3FF;                          \
                                                            \
            if (tile_bits & *src) row[x] = *src first_tile; \
            src++;                                          \
        }                                                   \
        map += 32;                                          \
    }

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
    FastClearMemory((u8 *)&VRAM + 0x4000, 0x800);
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = 0x000C;
    REG_BG1CNT = 0x0105;
    REG_BG2CNT = 0x0206;
    REG_BG3CNT = 0x030E;
    LoadDataInWordChuncks(&PLTT, ui_duel_number_glyphs_pal_token, 7 * 32);
    LoadDataInWordChuncks(&OBJ_PLTT, ui_duel_number_glyphs_pal_token, 7 * 32);
    LoadDataInWordChuncks((u8 *)&PLTT + 8 * 32, duel_field_palettes[DuelFieldState.mat], 32);
    FastClearMemory((u8 *)&VRAM + 0xC000, 64);
    LoadDataInWordChuncks((u8 *)&VRAM + 0xC040, ui_duel_number_glyphs, 0x7C0);
    frame = GetRoomFrameTiles();
    LoadDataInWordChuncks((u8 *)&VRAM + 0xC800, room_frame_tiles_table[frame], 0x1000);
    LoadDataInWordChuncks((u8 *)&PLTT + 9 * 32, room_frame_palette_table[frame], 32);
    ADD_HUD_MAP((u16 *)&VRAM, bg_duel_hud_map_0, +1)
    ADD_HUD_MAP((u16 *)((u8 *)&VRAM + 0x1800), bg_duel_hud_map_1, )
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
