#include "global.h"
#include "structs/SysState.h"
s32 RunDuelEnd(void);
s32 TurnOffDuelDisplayStep(void);
u32 EndPoolDuel(void) {
    struct O
    {
        u8 pad[0x226];
        u8 b;
    };
    if (((struct O *)&SysState)->b & 0x80) return (u16)TurnOffDuelDisplayStep();
    return (u16)RunDuelEnd();
}
