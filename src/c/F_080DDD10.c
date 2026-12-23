#include "global.h"

extern struct
{
    u32 *unk_0;
    u32 *unk_4;
} UnkRam_03000270;

void F_080DDD10(void) {
    REG_IME = 0;
    REG_IE &= ~(IE_SERIAL | IE_TIMER3);
    *UnkRam_03000270.unk_4 = 0;
    *UnkRam_03000270.unk_0 = 0;
    REG_IME = 1;
    REG_SIOCNT = 0x2000;
    REG_IF = IE_SERIAL | IE_TIMER3;
}
