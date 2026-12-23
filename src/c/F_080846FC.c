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
} UnkRam_0202B4D0;

extern const u32 field_position_sequence[];
extern const u16 destiny_board_palette_steps[][16];

/* the next colors of the Destiny Board's letters */
void F_080846FC(void) {
    if (UnkRam_0202B4D0.step++ > 22u) UnkRam_0202B4D0.step = 0;
    LoadDataInWordChuncks((u8 *)&PLTT + 0x40,
                          destiny_board_palette_steps[field_position_sequence[UnkRam_0202B4D0.step]], 32);
}
