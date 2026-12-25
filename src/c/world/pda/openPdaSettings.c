#include "global.h"
#include "structs/PdaSettings.h"
#include "game/gfx.h"
#include "game/objanime.h"

extern const u8 scene_pda_call_dialog_element_2[];
extern const u16 ui_pda_green_panel_pal[];
extern const u8 ui_pda_green_panel[];
extern const u16 ui_pda_red_arrows_pal[];
extern const u8 ui_pda_red_arrows[];
extern const u16 ui_duel_number_glyphs_pal_normal[];
extern const u8 *const sprites_field_cards_b_tiles_table[];
extern const void *const sprites_field_cards_b_layouts_table[];
void CardPileBackgroundLoad(void *map, u32, u32, u32, u32, const void *scene);
void FastClearMemory(void *dst, u32 size);
void CopyOptionsToPdaSettings(void);
void DrawPdaSettingNames(void);
void DrawPdaSettings(void);

/* 1 once it is shown */
s32 OpenPdaSettings(u16 *step) {
    switch (*step) {
        case 0:
            FastClearMemory(&PdaSettings, sizeof(PdaSettings));
            CopyOptionsToPdaSettings();
            REG_DISPCNT &= ~DISPCNT_BG1;
            FastClearMemory(BG_MAP(2), 0x800);
            CardPileBackgroundLoad(BG_MAP(2), 1, 207, 10, 2, scene_pda_call_dialog_element_2);
            LoadDataInWordChuncks(OBJ_PALETTE(4), ui_pda_green_panel_pal, 32);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x10), ui_pda_green_panel, 12, 8);
            LoadDataInWordChuncks(OBJ_PALETTE(2), ui_pda_red_arrows_pal, 32);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x30C), ui_pda_red_arrows, 5, 2);
            LoadDataInWordChuncks(OBJ_PALETTE(3), ui_duel_number_glyphs_pal_normal, 32);
            LoadTiles2D(OBJ_TILE_ADDRESS(0x40), sprites_field_cards_b_tiles_table[22], 16, 4);
            ObjAnimeInit(&PdaSettings.cursor, sprites_field_cards_b_layouts_table[22],
                         OBJ_TILE_PALETTE(64, 3), 1);
            ObjAnimeSetAnim(&PdaSettings.cursor, 0, 1);
            (*step)++;
            break;
        case 1:
            DrawPdaSettingNames();
            DrawPdaSettings();
            *step = 0;
            return 1;
    }
    return 0;
}
