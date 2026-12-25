#include "global.h"
#include "structs/ScreenWork.h"
#include "game/activation_settings.h"
#include "game/bg.h"
#include "game/card_icons.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "structs/TextState.h"

extern u8 ActivationSettingSprites[], ScreenTextCanvas[];
extern const u8 ui_duel_number_glyphs_pal_token[], ui_duel_small_digits[], ui_duel_timer[],
    ui_duel_checkbox_pal[], ui_duel_checkbox[], ui_system_debug_font_pal[], bg_menu_a_pal_0[], bg_menu_a[];
extern const u16 bg_menu_a_map_0[], bg_menu_a_map_1[];
void InitActivationSettings(u16 card, u32 settings);
void UpdateActivationSettings(void);
void BgResetOffsets(void);
void ClearSprites(void *sprites);
void FadeScreenToBlack(void);
void CopyTilesToObjColumns(void *dst, const void *tiles, u16 width, u16 height, u16 stride);

/* numbers a rectangle of the map with the tiles in order */
#define NUMBER_TILES(cells, first, width, height) \
    map = cells;                                  \
    tile = first;                                 \
    for (y = 0; y < (height); y++) {              \
        for (x = 0; x < (width); x++) {           \
            map[x] = tile;                        \
            tile++;                               \
        }                                         \
        map += 32;                                \
    }

#define SWAP_PIXELS(byte) (((u8)(byte) & 0xF0) >> 4 & 15 | ((u8)(byte) & 15) << 4)
/* four pixels in the other order */
#define FLIP_PIXELS(pixels) (SWAP_PIXELS((pixels) >> 8) | SWAP_PIXELS(pixels) << 8)

#define STATS card_stats[ACTIVATION_SETTING_SCREEN->card]

void OpenActivationSettings(u16 card, u32 settings, u16 in_duel) {
    u16 *map;
    const u16 *src;
    u16 tile;
    s32 x, y;

    InitActivationSettings(card, settings);
    ACTIVATION_SETTING_SCREEN->in_duel = in_duel;
    FastClearMemory(&VRAM, 0x2000);
    BgResetOffsets();
    SetTextCanvas(ScreenTextCanvas);
    ClearSprites(ActivationSettingSprites);
    REG_DISPCNT = 0;
    SysState.unk_174 = 1;
    REG_BG0CNT = 6;
    REG_BG1CNT = 0x10C;
    REG_BG2CNT = 0x205;
    REG_BG3CNT = 0x307;
    if (in_duel) {
        LoadDataInWordChuncks(&OBJ_PLTT, ui_duel_number_glyphs_pal_token, 64);
        LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x40, ui_duel_number_glyphs_pal_token + 128, 32);
        LoadTiles2D(OBJ_TILE_ADDRESS(908), ui_duel_small_digits, 10, 1);
        CopyTilesToObjColumns(OBJ_TILE_ADDRESS(846), ui_duel_timer, 4, 2, 4);
        CopyTilesToObjColumns(OBJ_TILE_ADDRESS(850), ui_duel_timer + 256, 2, 2, 4);
        map = (u16 *)OBJ_TILE_ADDRESS(845);
        src = (const u16 *)(ui_duel_timer + 320);
        for (y = 0; y < 2; y++) {
            for (x = 0; x < 8; x++) {
                map[1] = FLIP_PIXELS(src[0]);
                map[0] = FLIP_PIXELS(src[1]);
                map += 2;
                src += 2;
            }
            src = (const u16 *)(ui_duel_timer + 448);
            map = (u16 *)OBJ_TILE_ADDRESS(877);
        }
    }
    LoadDataInWordChuncks(&PLTT, ui_system_debug_font_pal, 32);
    map = (u16 *)((u8 *)&PLTT + 0x10);
    *map = 0;
    LoadDataInWordChuncks((u8 *)&PLTT + 0x140, bg_menu_a_pal_0, 128);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x140, ui_duel_checkbox_pal, 32);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0xE0, ui_system_debug_font_pal, 32);
    map = (u16 *)((u8 *)&OBJ_PLTT + 0xF0);
    *map = 0;
    map = (u16 *)((u8 *)&OBJ_PLTT + 0xE2);
    *map = 0;
    map = (u16 *)((u8 *)&OBJ_PLTT + 0xFC);
    *map = 0x7BDE;
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x1C0, ATTRIBUTE_ICON_PALETTE(STATS), 32);
    LoadDataInWordChuncks((u16 *)((u8 *)&VRAM + 0x4040), bg_menu_a, 0xDA0);
    LoadTiles2D(OBJ_TILE_ADDRESS(840), ATTRIBUTE_ICON(STATS), 2, 2);
    LoadTiles2D(OBJ_TILE_ADDRESS(512), ui_duel_checkbox, 2, 2);
    if (CARD_STATS_SUBTYPE(STATS)) {
        LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x1E0, icon_spell_trap_pal, 32);
        LoadTiles2D(OBJ_TILE_ADDRESS(842), SPELL_TRAP_ICON(STATS), 2, 2);
    } else {
        FastClearMemory(OBJ_TILE_ADDRESS(842), 64);
        FastClearMemory(OBJ_TILE_ADDRESS(874), 64);
    }
    InitTextCanvas(12, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    DrawText(2, 4, 0x2008, str_activation_setting);
    DrawText(2, 4, 7, str_activation_setting);
    CopyTextToObj(OBJ_TILE_ADDRESS(640), 0);
    LoadActivationSettingCard(in_duel);
    DRAW_SCREEN_MAP((u16 *)((u8 *)&VRAM + 0x1000), bg_menu_a_map_0, 20, +1)
    DRAW_SCREEN_MAP((u16 *)((u8 *)&VRAM + 0x1800), bg_menu_a_map_1, 32, +1)
    NUMBER_TILES((u16 *)((u8 *)&VRAM + 0x784), 111, 26, 2)
    NUMBER_TILES((u16 *)((u8 *)&VRAM + 4), 163, 26, 2)
    NUMBER_TILES((u16 *)((u8 *)&VRAM + 0x84), 215, 26, 28)
    ACTIVATION_SETTING_SCREEN->row = 7;
    ACTIVATION_SETTING_SCREEN->cursor_line = 1;
    ACTIVATION_SETTING_SCREEN->scroll_y = 0;
    DrawActivationSettingRow(GetActivationSettingCount() - 2);
    ACTIVATION_SETTING_SCREEN->row = 0;
    DrawActivationSettingRow(GetActivationSettingCount() - 1);
    ACTIVATION_SETTING_SCREEN->row++;
    for (y = 0; y < 4; y++) {
        DrawActivationSettingRow(y);
        ACTIVATION_SETTING_SCREEN->row++;
    }
    ACTIVATION_SETTING_SCREEN->row = 0;
    ACTIVATION_SETTING_SCREEN->step = SETTINGS_IDLE;
    ACTIVATION_SETTING_SCREEN->frames = 0;
    SysState.vblank_callback = UpdateActivationSettings;
    FadeScreenToBlack();
    REG_WIN0H = WINDOW_RANGE(0, 240);
    REG_WIN0V = WINDOW_RANGE(16, 48);
    REG_WIN1H = WINDOW_RANGE(0, 240);
    REG_WIN1V = WINDOW_RANGE(112, 160);
    REG_WININ = 0x1F1F;
    REG_WINOUT = 0x1F3F;
    REG_DISPCNT |= DISPCNT_BG0 | DISPCNT_BG1 | DISPCNT_BG2 | DISPCNT_BG3 | DISPCNT_OBJ;
}
