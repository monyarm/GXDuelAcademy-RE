#include "global.h"
#include "structs/SoundDriver.h"

struct Off0
{
    u8 _pad0[16];
    s32 m16;
};
void F_080F0E4C(s32 a0, u32 a1) {
    F_080F0DA0();
    ((struct Off0 *)&SoundDriver)->m16 = a1;
}
