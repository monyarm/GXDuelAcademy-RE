#include "global.h"
#include "structs/DuelFieldState.h"

void SetUpDuelTextBox(u32);

void F_08098A48(void) {
    SetUpDuelTextBox(2);
    DuelFieldState.unk_1A_0 = 1;
    DuelFieldState.unk_1C_0 &= 0xF7F;
    DuelFieldState.unk_1C_13 = 0;
    DuelFieldState.unk_1C_14 = 0;
    DuelFieldState.unk_1C_15 = 0;
    DuelFieldState.unk_1E = 0;
    DuelFieldState.unk_22_0 = 15;
    DuelFieldState.unk_A = 0;
    DuelFieldState.unk_C = 0;
}
