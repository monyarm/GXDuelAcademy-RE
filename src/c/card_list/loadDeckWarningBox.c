#include "global.h"
#include "sheets.h"

extern const u8 ui_deck_warning_box_pal[];

void LoadDeckWarningBox(void) {
    LOAD_PALETTES(OBJ_PALETTE(5), ui_deck_warning_box_pal, 1);
    LOAD_SHEET(OBJ_TILE_ADDRESS(288), ui_deck_warning_box);
}
