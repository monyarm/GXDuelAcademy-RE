#include "global.h"
#include "sheets.h"

extern const u8 ui_password_swirl_pal[];
extern const u8 ui_password_ui_password_digits_pal_empty_slot[];
extern const u8 ui_password_ui_password_digits_pal_entered[];
extern const u8 ui_password_ui_password_digits_pal_glow_0[];
extern const u8 ui_password_ui_password_digits_pal_main[];

void LoadPasswordGraphics(void) {
    LOAD_PALETTES(OBJ_PALETTE(3), ui_password_ui_password_digits_pal_glow_0, 1);
    LOAD_PALETTES(OBJ_PALETTE(4), ui_password_ui_password_digits_pal_glow_0, 1);
    LOAD_PALETTES(OBJ_PALETTE(5), ui_password_ui_password_digits_pal_empty_slot, 1);
    LOAD_PALETTES(OBJ_PALETTE(6), ui_password_ui_password_digits_pal_entered, 1);
    LOAD_PALETTES(OBJ_PALETTE(7), ui_password_ui_password_digits_pal_entered, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(128), ui_password_ui_password_digits);
    LOAD_PALETTES(OBJ_PALETTE(1), ui_password_ui_password_digits_pal_main, 1);
    LoadTiles2D(OBJ_TILE_ADDRESS(16), ui_ui_elements, 16, 4);
    LOAD_PALETTES(OBJ_PALETTE(8), ui_password_swirl_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(152), ui_password_swirl);
    LoadTiles2D(OBJ_TILE_ADDRESS(64), ui_password_swirl + 768, 8, 1);
}
