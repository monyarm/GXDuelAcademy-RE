#include "global.h"
#include "structs/SysState.h"
s32 RunDuelEnd(void);
s32 TurnOffDuelDisplayStep(void);
u32 EndPoolDuel(void) {
    if (SysState.timed_duel_selected) return (u16)TurnOffDuelDisplayStep();
    return (u16)RunDuelEnd();
}
