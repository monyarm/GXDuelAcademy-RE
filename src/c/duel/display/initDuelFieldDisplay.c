#include "global.h"
#include "structs/SaveData.h"
#include "game/bg.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/Unk19EE0.h"

void F_0809A1E0(void);
void DrawLifePoints(u32 player, u32 number);

s32 InitDuelFieldDisplay(void) {
    FastClearMemory(&DuelFieldState, sizeof DuelFieldState);
    *(u8 *)((u8 *)&DuelFieldState + 0x14) = 255;
    DuelFieldState.layout = SAVE_OPTIONS.unk_1_6;
    DuelFieldState.unk_28 = 2;
    DuelFieldState.unk_29 = 1;
    F_0809A1E0();
    DrawLifePoints(0, UnkRam_02019EE0.shown_life_points[0]);
    DrawLifePoints(1, UnkRam_02019EE0.shown_life_points[1]);
    return 1;
}
