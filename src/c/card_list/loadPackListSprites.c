#include "global.h"
#include "sheets.h"

extern const u8 ui_card_info_lr_buttons_pal[];
extern const u8 ui_deck_count_digits_pal[];
extern const u8 ui_deck_sort_icons_pal[];
extern const u8 ui_pack_ui_pack_digits_pal[];
extern const u8 ui_system_debug_font_pal[];
extern const u8 ui_ui_elements_pal[];

void LoadPackListSprites(void) {
    LOAD_SHEET(OBJ_TILE_ADDRESS(716), ui_deck_count_digits);
    LOAD_PALETTES(OBJ_PALETTE(1), ui_card_info_lr_buttons_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(864), ui_deck_slots);
    LOAD_SHEET(OBJ_TILE_ADDRESS(684), ui_deck_meter_bar);
    LOAD_PALETTES(OBJ_PALETTE(4), ui_deck_count_digits_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(32), ui_deck_info_frame);
    LOAD_SHEET(OBJ_TILE_ADDRESS(728), ui_deck_blue_bar);
    LOAD_SHEET(OBJ_TILE_ADDRESS(632), ui_pack_complete_new);
    LOAD_PALETTES(OBJ_PALETTE(3), ui_ui_elements_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(792), ui_card_info_frame_small);
    LOAD_PALETTES(OBJ_PALETTE(2), ui_deck_sort_icons_pal, 1);
    LOAD_PALETTES(OBJ_PALETTE(7), ui_pack_ui_pack_digits_pal, 1);
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(652), ui_ui_elements, 320);
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(662), ui_ui_elements + 1472, 64);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_system_debug_font_pal, 1);
    *OBJ_COLOR(0) = 0;
}
