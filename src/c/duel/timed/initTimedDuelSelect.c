#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void FastClearMemory(void *dst, u32 size);
void OpenTimedDuelsInReach(void);
void CountTimedDuelsWon(void);
void LoadTimedDuelSelect(void);
void DrawTimedDuelTierMaps(void);
void SetTimedDuelRowOffset(u16);

s32 InitTimedDuelSelect(void) {
    FastClearMemory(TIMED_DUEL_SELECT, sizeof(struct TimedDuelSelect));
    OpenTimedDuelsInReach();
    CountTimedDuelsWon();
    LoadTimedDuelSelect();
    DrawTimedDuelTierMaps();
    SetTimedDuelRowOffset(0x110);
    TIMED_DUEL_SELECT->chosen_tier = 5;
    SysState.timed_duel_selected = 1;
    return 1;
}
