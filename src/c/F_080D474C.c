#include "global.h"
#include "sheets.h"
#include "structs/TextState.h"
#include "game/gfx.h"

void LoadCardStatIcons(void);

extern const u8 ui_deck_slot_blink_pal_0[];

void F_080D474C(void) {
    vu16 *palette = (vu16 *)&PLTT;

    LoadCardStatIcons();
    LOAD_TILES(BG_TILE_ADDRESS(2, 0xAA), ui_deck_slot_blink);
    LoadDataInWordChuncks((void *)palette, ui_deck_slot_blink_pal_0, 32);
    *palette = 0x294A;
}
