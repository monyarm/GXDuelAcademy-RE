#include "global.h"
#include "sheets.h"

extern const u8 ui_card_info_lr_buttons_pal[];
extern const u8 ui_deck_count_digits_pal[];
extern const u8 ui_deck_status_icons_pal[];
extern const u8 ui_system_debug_font_pal[];

void LoadDeckInfoSprites(void) {
    LOAD_PALETTES(OBJ_PALETTE(1), ui_card_info_lr_buttons_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(864), ui_deck_slots);
    LOAD_SHEET(OBJ_TILE_ADDRESS(684), ui_deck_meter_bar);
    LOAD_PALETTES(OBJ_PALETTE(4), ui_deck_count_digits_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(32), ui_deck_info_frame);
    LOAD_SHEET(OBJ_TILE_ADDRESS(728), ui_deck_blue_bar);
    LOAD_PALETTES(OBJ_PALETTE(3), ui_deck_status_icons_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(716), ui_deck_status_icons);
    LOAD_SHEET(OBJ_TILE_ADDRESS(792), ui_card_info_frame_small);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_system_debug_font_pal, 1);
    *OBJ_COLOR(0) = 0;
    return;
}
