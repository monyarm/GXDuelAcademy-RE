#include "global.h"
#include "game/duel.h"
#include "structs/SaveData.h"
#include "game/bg.h"
#include "game/save.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelProgress.h"

void LoadDuelField(void);
void DrawLifePoints(u32 player, u32 number);

s32 InitDuelFieldDisplay(void) {
    FastClearMemory(&DuelFieldState, sizeof DuelFieldState);
    DuelFieldState.info_card = LOCATION_NONE;
    DuelFieldState.layout = SAVE_OPTIONS.field_layout;
    DuelFieldState.cursor_column = 2;
    DuelFieldState.cursor_row = 1;
    LoadDuelField();
    DrawLifePoints(0, DuelProgress.shown_life_points[0]);
    DrawLifePoints(1, DuelProgress.shown_life_points[1]);
    return 1;
}
