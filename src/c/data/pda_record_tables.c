#include "global.h"
#include "game/steps.h"
#include "strings/system_string.h"

u16 InitPdaDuelRecord(void);
u16 FadeInPdaDuelRecord(void);
u16 F_080C4444(void);
u16 FadeOutPdaDuelRecord(void);
u16 ClosePdaDuelRecord(void);

/* by enum Period */
const char *const period_icons[] = {
    ui_am,
    ui_pm,
    ui_night,
};

/* which duelist of the record screen each cell of its 3x3 grid shows (F_080C3140); the middle one is the player */
const u16 pda_record_cells[3][3] = {
    {6, 5, 4},
    {7, 0, 7},
    {1, 2, 3},
};

const char *const pda_setting_names[] = {
    str_animation_speed, str_confirm_activation, str_simple_battle, str_duel_direction, str_card_name,
};

/* F_080C4558 */
const StepFunc D_097F33B0[] = {
    InitPdaDuelRecord, FadeInPdaDuelRecord, F_080C4444, FadeOutPdaDuelRecord, ClosePdaDuelRecord, NULL,
};
