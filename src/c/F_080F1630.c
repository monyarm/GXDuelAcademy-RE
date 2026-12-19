#include "global.h"
#include "structs/SoundDriver.h"

struct Off0
{
    u8 _pad0[24];
    s32 m24;
};
s32 F_080F1630(void) {
    return ((struct Off0 *)&SoundDriver)->m24;
}
