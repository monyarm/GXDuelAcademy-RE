#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"
#include "structs/SysState.h"

extern const u8 ui_deck_slot_blink_pal_0[][32];

void UpdateDeckSlotBlink(void) {
    u16 frame = SysState.vblank_count / 8 % 3u;
    const u8 *colors = ui_deck_slot_blink_pal_0[0];
    vu16 *palette;

    colors += frame * 32;
    palette = (vu16 *)&PLTT;
    LoadDataInWordChuncks((void *)palette, colors, 32);
    *palette = 0x294A;
}
