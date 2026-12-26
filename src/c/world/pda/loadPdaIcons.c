#include "global.h"
#include "sheets.h"
#include "structs/PdaScreen.h"

extern const u8 ui_pda_dp_digits_pal_normal[];
extern const u8 ui_pda_hex_tiles_pal[];
extern const u8 ui_pda_link_disabled_icon_pal[];
extern const u8 ui_pda_menu_icons_pal_0[];
extern const u8 ui_pda_record_labels_pal[];
extern const u8 ui_pda_vs_icons_pal[];

void LoadPdaIcons(void) {
    LOAD_PALETTES(BG_PALETTE(12), ui_pda_dp_digits_pal_normal, 1);
    LOAD_TILES(BG_TILE_ADDRESS(2, 2), ui_pda_dp_digits);
    LOAD_PALETTES(OBJ_PALETTE(14), ui_pda_record_labels_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(846), ui_pda_record_labels);
    LOAD_PALETTES(OBJ_PALETTE(15), ui_pda_hex_tiles_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(908), ui_pda_hex_tiles);
    LOAD_SHEET(OBJ_TILE_ADDRESS(916), ui_pda_hexagon);
    LOAD_PALETTES(OBJ_PALETTE(10), ui_pda_menu_icons_pal_0, 4);
    LOAD_SHEET(OBJ_TILE_ADDRESS(832), ui_pda_menu_icons);
    if (PdaScreen.on_ds) {
        LOAD_PALETTES(OBJ_PALETTE(9), ui_pda_link_disabled_icon_pal, 1);
        LOAD_SHEET(OBJ_TILE_ADDRESS(920), ui_pda_link_disabled_icon);
    } else {
        LOAD_PALETTES(OBJ_PALETTE(9), ui_pda_vs_icons_pal, 1);
        LOAD_SHEET(OBJ_TILE_ADDRESS(920), ui_pda_vs_icons);
    }
}
