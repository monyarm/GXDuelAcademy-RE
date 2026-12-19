#include "global.h"
#include "structs/SoundDriver.h"

struct Elem0
{
    u8 field_0;
    u8 _pad0[3];
};
u32 F_080F0EE8(u32 a0) {
    SoundDriver.unk_381 = 0;
    ((struct Elem0 *)&SoundDriver)[224].field_0 = a0;
    return a0;
}
