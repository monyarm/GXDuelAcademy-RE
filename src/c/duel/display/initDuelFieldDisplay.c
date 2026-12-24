#include "global.h"
#include "structs/SaveData.h"
#include "game/bg.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelProgress.h"

void LoadDuelField(void);
void DrawLifePoints(u32 player, u32 number);

s32 InitDuelFieldDisplay(void) {
    FastClearMemory(&DuelFieldState, sizeof DuelFieldState);
    *(u8 *)((u8 *)&DuelFieldState + 0x14) = 255;
    DuelFieldState.layout = SAVE_OPTIONS.unk_1_6;
    DuelFieldState.cursor_column = 2;
    DuelFieldState.cursor_row = 1;
    LoadDuelField();
    DrawLifePoints(0, DuelProgress.shown_life_points[0]);
    DrawLifePoints(1, DuelProgress.shown_life_points[1]);
    return 1;
}
