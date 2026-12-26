#include "global.h"
#include "sheets.h"

extern const u8 ui_pack_buttons_pal[];
extern const u8 ui_pack_ui_pack_digits_pal[];
extern const u8 ui_pack_ui_pack_icons_pal[];
extern const u8 ui_password_ui_password_digits_pal_main[];

void LoadShopPackSprites(void) {
    LOAD_PALETTES(OBJ_PALETTE(3), ui_pack_ui_pack_icons_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(64), ui_pack_ui_pack_icons);
    LOAD_PALETTES(OBJ_PALETTE(1), ui_password_ui_password_digits_pal_main, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(16), ui_ui_elements);
    LOAD_PALETTES(OBJ_PALETTE(2), ui_pack_ui_pack_digits_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(1), ui_pack_ui_pack_digits);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_pack_buttons_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(128), ui_pack_buttons);
}
