#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

void LoadCardStatIcons(void);

extern const u8 ui_deck_slot_blink[], ui_deck_slot_blink_pal_0[];

void F_080D474C(void) {
    vu16 *palette = (vu16 *)&PLTT;

    LoadCardStatIcons();
    LoadDataInWordChuncks((u8 *)&VRAM + 0x9540, ui_deck_slot_blink, 64);
    LoadDataInWordChuncks((void *)palette, ui_deck_slot_blink_pal_0, 32);
    *palette = 0x294A;
}
