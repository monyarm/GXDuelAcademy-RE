#include "global.h"
#include "sheets.h"
#include "game/card_list_tiles.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u8 ui_deck_slots_pal_slifer[][32]; /* one per dorm */
extern const u8 ui_deck_count_digits_pal[];
extern const u8 ui_ui_elements_pal[], ui_system_debug_font_pal[], ui_deck_sort_icons_pal[];

void LoadCardListSprites(void) {
    LOAD_SHEET(OBJ_TILE_ADDRESS(LIST_TILE_DECK_COUNT_DIGITS), ui_deck_count_digits);
    LoadDataInWordChuncks(OBJ_PALETTE(1), ui_deck_slots_pal_slifer[CardListScreen.unk_1903_0], 32);
    LOAD_SHEET(OBJ_TILE_ADDRESS(LIST_TILE_CURSOR_BAR), ui_deck_slots);
    LOAD_SHEET(OBJ_TILE_ADDRESS(LIST_TILE_SCROLL_BAR), ui_deck_meter_bar);
    LOAD_PALETTES(OBJ_PALETTE(4), ui_deck_count_digits_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(LIST_TILE_BOX_LEFT), ui_deck_info_frame);
    LOAD_SHEET(OBJ_TILE_ADDRESS(LIST_TILE_CARD_NAME_BAR), ui_deck_blue_bar);
    LOAD_PALETTES(OBJ_PALETTE(3), ui_ui_elements_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(LIST_TILE_CARD_FRAMES), ui_card_info_frame_small);
    LOAD_PALETTES(OBJ_PALETTE(0), ui_system_debug_font_pal, 1);
    *OBJ_COLOR(0) = 0;
    LOAD_PALETTES(OBJ_PALETTE(2), ui_deck_sort_icons_pal, 1);
}
