#include "global.h"
#include "game/steps.h"
#include "strings/system_string.h"

u16 OpenSettingsScreen(void);
u16 FadeInSettingsScreen(void);
u16 RunPdaSettings(void);
u16 FadeOutSettingsScreen(void);
u16 CloseSettingsScreen(void);

/* by enum Period */
const char *const period_icons[] = {
    ui_am,
    ui_pm,
    ui_night,
};

/* which duelist of the record screen each cell of its 3x3 grid shows (RunPdaDuelists); the middle one is the player */
const u16 pda_duelist_cells[3][3] = {
    {6, 5, 4},
    {7, 0, 7},
    {1, 2, 3},
};

const char *const pda_setting_names[] = {
    str_animation_speed, str_confirm_activation, str_simple_battle, str_duel_direction, str_card_name,
};

/* RunSettingsScreen */
const StepFunc settings_screen_steps[] = {
    OpenSettingsScreen,    FadeInSettingsScreen, RunPdaSettings,
    FadeOutSettingsScreen, CloseSettingsScreen,  NULL,
};
