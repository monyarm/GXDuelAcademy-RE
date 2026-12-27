#include "global.h"
#include "game/bg.h"
#include "structs/SaveData.h"
void SetRomLanguage(void);
void SetDP(u32 points);
void WriteStarterDecks(void);
void JustReturns3(void);
void InitSchoolYear(void);
void UpdateHeadChecksum(void);
void WriteSaveData(void);

void StartNewSave(void) {
    FastClearMemory(&SaveData, sizeof(SaveData));
    SetRomLanguage();
    SAVE_ANIMATION_SPEED = 1;
    SAVE_CONFIRM_ACTIVATION = 0;
    SAVE_SIMPLE_BATTLE = 0;
    SAVE_SHOW_CUT_INS = 1;
    SAVE_JAPANESE_NAMES = 1;
    SetDP(0);
    SaveData.player.rank = RANK_APPRENTICE_DUELIST;
    WriteStarterDecks();
    SaveData.today = 0;
    SaveData.room = ROOM_CURRENT_ROOM;
    SaveData.period = PERIOD_MORNING;
    JustReturns3();
    InitSchoolYear();
    UpdateHeadChecksum();
    WriteSaveData();
}
