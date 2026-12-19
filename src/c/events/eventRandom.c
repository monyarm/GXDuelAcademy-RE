#include "global.h"

extern u32 UnkRam_03002EC0;

struct Off0
{
    u8 _pad0[36];
    u16 m36;
};
s32 EventRandom(u16 *a0) {
    s32 v0;
    v0 = *a0;
    if (v0 != 0) {
        ((struct Off0 *)&UnkRam_03002EC0)->m36 = Mod(65535 & Random(), v0);
    } else {
        ((struct Off0 *)&UnkRam_03002EC0)->m36 = v0;
    }
    return 1;
}
