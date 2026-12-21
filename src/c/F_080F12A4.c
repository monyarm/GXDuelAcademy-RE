#include "global.h"
#include "structs/SoundDriver.h"

extern u8 SoundDriver_[] asm("SoundDriver");

void F_080F12A4(u32 a0) {
    SoundDriver.unk_388 = a0 & 3;
    F_080F091C();
}
