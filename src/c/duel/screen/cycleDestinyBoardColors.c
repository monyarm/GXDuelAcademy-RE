#include "global.h"
#include "structs/SpecialWin.h"
#include "structs/TextState.h"
#include "game/gfx.h"

extern const u32 field_position_sequence[];
extern const u16 destiny_board_palette_steps[][16];

/* the next colors of the Destiny Board's letters */
void CycleDestinyBoardColors(void) {
    if (SpecialWinScreen.frames++ > 22u) SpecialWinScreen.frames = 0;
    LoadDataInWordChuncks((u8 *)&PLTT + 0x40,
                          destiny_board_palette_steps[field_position_sequence[SpecialWinScreen.frames]], 32);
}
