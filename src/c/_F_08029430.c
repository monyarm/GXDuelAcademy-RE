#include "global.h"
#include "structs/SysState.h"

struct SysState208
{
    u8 pad[0x208];
    u8 field;
};

void F_08029430(void) {
    u8 mask;
    F_080DC470();
    mask = 8;
    ((struct SysState208 *)&SysState)->field &= ~mask;
}
