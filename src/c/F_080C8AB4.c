#include "global.h"
#include "structs/SysState.h"
#include "structs/TimedDuelScreen.h"

void FastClearMemory(void *dst, u32 size);
void F_080C8A2C(void);
void CountTimedDuelsWon(void);
void LoadTimedDuelSelect(void);
void DrawTimedDuelTierMaps(void);
void F_080C89AC(u16);

/* sets up the choice of the timed duel */
s32 F_080C8AB4(void) {
    FastClearMemory(TIMED_DUEL_SELECT, sizeof(struct TimedDuelSelect));
    F_080C8A2C();
    CountTimedDuelsWon();
    LoadTimedDuelSelect();
    DrawTimedDuelTierMaps();
    F_080C89AC(0x110);
    TIMED_DUEL_SELECT->chosen_tier = 5;
    SysState.unk_224_23 = 1;
    return 1;
}
