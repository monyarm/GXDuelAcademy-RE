#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/CardListScreen.h"

extern const u8 ui_deck_slots_pal_slifer[][32]; /* one per dorm */
extern const u8 ui_deck_count_digits[], ui_deck_count_digits_pal[];
extern const u8 ui_deck_slots[], ui_deck_meter_bar[], ui_deck_info_frame[], ui_deck_blue_bar[];
extern const u8 ui_card_info_frame_small[];
extern const u8 ui_ui_elements_pal[], ui_system_debug_font_pal[], ui_deck_sort_icons_pal[];

void LoadCardListSprites(void) {
    LoadTiles2D(OBJ_TILE_ADDRESS(0x2CC), ui_deck_count_digits, 10, 2);
    LoadDataInWordChuncks(OBJ_PALETTE(1), ui_deck_slots_pal_slifer[CardListScreen.unk_1903_0], 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x360), ui_deck_slots, 12, 5);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x2AC), ui_deck_meter_bar, 10, 1);
    LoadDataInWordChuncks(OBJ_PALETTE(4), ui_deck_count_digits_pal, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x20), ui_deck_info_frame, 19, 4);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x2D8), ui_deck_blue_bar, 5, 2);
    LoadDataInWordChuncks(OBJ_PALETTE(3), ui_ui_elements_pal, 32);
    LoadTiles2D(OBJ_TILE_ADDRESS(0x318), ui_card_info_frame_small, 8, 8);
    LoadDataInWordChuncks(&OBJ_PLTT, ui_system_debug_font_pal, 32);
    *(u16 *)&OBJ_PLTT = 0;
    LoadDataInWordChuncks(OBJ_PALETTE(2), ui_deck_sort_icons_pal, 32);
}
