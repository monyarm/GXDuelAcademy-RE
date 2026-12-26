#include "global.h"
#include "sheets.h"

extern const u8 ui_deck_card_type_frames_pal[];
extern const u8 ui_deck_stat_glyphs_pal[];

void LoadCardStatIcons(void) {
    LOAD_PALETTES(BG_PALETTE(9), ui_deck_stat_glyphs_pal, 1);
    LOAD_TILES(BG_TILE_ADDRESS(2, 154), ui_deck_stat_glyphs);
    LOAD_PALETTES(BG_PALETTE(10), ui_deck_card_type_frames_pal, 1);
    LOAD_TILES(BG_TILE_ADDRESS(2, 118), ui_deck_card_type_frames);
}
