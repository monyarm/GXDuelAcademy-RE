#include "global.h"
#include "structs/SysState.h"

struct SysStateOverlay
{
    u8 pad[0x148];
    u16 value_148;
};

s32 F_080D1F54(void);

s32 F_080D17EC(void) {
    if (F_080D1F54() != 0) return 1;
    if ((((struct SysStateOverlay *)&SysState)->value_148 & 2) != 0) return 1;
    return 0;
}
