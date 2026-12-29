#include "global.h"
#include "structs/EndingScreen.h"
#include "game/steps.h"
#include "structs/SysState.h"

extern struct DuelRunner duel_runners[5];

/* sets a duel of a type up (SysState.run_duel); 0 when there is no such type */
u32 StartDuel(DuelKind16 type, u16 duel) {
    u32 i;

    for (i = 0; i < 5; i++) {
        if (duel_runners[i].type == type) {
            SysState.duel = duel;
            SysState.duel_kind = duel_runners[i].type;
            SysState.duel_linked = duel_runners[i].linked;
            SysState.run_duel = duel_runners[i].run;
            SysState.duel_step = 0;
            SysState.duel_substep = 0;
            return 1;
        }
    }
    SysState.duel = 0;
    SysState.duel_kind = 0;
    SysState.run_duel = NULL;
    return 0;
}
