#include "global.h"
#include "structs/DuelFieldState.h"

void SetUpDuelTextBox(u32);

void ResetDuelTextBox(void) {
    SetUpDuelTextBox(2);
    DuelFieldState.unk_1A_0 = 1;
    DuelFieldState.unk_1C_0 &= 0xF7F;
    DuelFieldState.unk_1C_13 = 0;
    DuelFieldState.unk_1C_14 = 0;
    DuelFieldState.unk_1C_15 = 0;
    DuelFieldState.text_width = 0;
    DuelFieldState.unk_22_0 = 15;
    DuelFieldState.scratch = 0;
    DuelFieldState.scratch_2 = 0;
}
