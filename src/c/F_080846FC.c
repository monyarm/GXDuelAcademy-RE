#include "global.h"
#include "structs/TextState.h"
#include "game/gfx.h"

extern struct
{
    u16 unk_0;
    u16 unk_2_0:4;
    u16 step:8;
    u16 unk_2_12:4;
    u8 unk_4[4];
} SpecialWinScreen;

extern const u32 field_position_sequence[];
extern const u16 destiny_board_palette_steps[][16];

/* the next colors of the Destiny Board's letters */
void F_080846FC(void) {
    if (SpecialWinScreen.step++ > 22u) SpecialWinScreen.step = 0;
    LoadDataInWordChuncks((u8 *)&PLTT + 0x40,
                          destiny_board_palette_steps[field_position_sequence[SpecialWinScreen.step]], 32);
}
