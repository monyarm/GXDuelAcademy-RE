#include "global.h"
#include "game/bg.h"
#include "structs/SaveData.h"
void SetRomLanguage(void);
void SetDP(u32 points);
void F_080E15CC(void);
void JustReturns3(void);
void InitSchoolYear(void);
void UpdateHeadChecksum(void);
void WriteSaveData(void);

/* starts a new save */
void StartNewSave(void) {
    FastClearMemory(&SaveData, sizeof(SaveData));
    SetRomLanguage();
    SAVE_ANIMATION_SPEED = 1;
    SAVE_CONFIRM_ACTIVATION = 0;
    SAVE_OPTION_0_6 = 0;
    SAVE_SHOW_CUT_INS = 1;
    SAVE_JAPANESE_NAMES = 1;
    SetDP(0);
    SaveData.player.rank = 12;
    F_080E15CC();
    SaveData.week_day = 0;
    SaveData.room = 26;
    SaveData.period = 0;
    JustReturns3();
    InitSchoolYear();
    UpdateHeadChecksum();
    WriteSaveData();
}
