#include "global.h"
#include "structs/SoundDriver.h"

struct Elem0
{
    u8 field_0;
    u8 _pad0[3];
};
void F_080F18F4(u32 a0, u32 a1, u32 a2) {
    u8 *p0;
    p0 = (u8 *)&SoundDriver;
    F_080F1820(a0, a1);
    ((struct Elem0 *)&SoundDriver)[224].field_0 = a2;
    SoundDriver.target_volume = 16;
    p0[895] = 0;
    p0[894] = 0;
    return;
}
