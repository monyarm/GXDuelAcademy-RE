#include "global.h"
#include "structs/SysState.h"
u16 F_08009E90(void);
void F_08022B6C(void);
void F_080061E8(void);
void F_0807A0AC(u16 duel);

/* sets a duel up (a step of a DuelRunner) */
u16 F_08005F5C(void) {
    switch (SysState.duel_substep) {
        case 0:
            F_08022B6C();
            F_0807A0AC(SysState.duel);
            F_080061E8();
            SysState.vblank_timer_on = 0;
            SysState.vblank_timer = 0;
            SysState.duel_substep++;
            return 0;
        default:
            return F_08009E90();
    }
}
