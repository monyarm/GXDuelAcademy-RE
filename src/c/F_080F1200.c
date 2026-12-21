// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

extern u8 SoundDriver_[] asm("SoundDriver");
extern u8 UnkRam_03000D6C[];

void F_080F1200(s32 a0) {
    if (a0 <= 0x3F) {
        SoundDriver_[0x37C] = a0;
        SoundDriver_[0x37D] = 0x3F;
    } else {
        SoundDriver_[0x37C] = 0x3F;
        SoundDriver_[0x37D] = 0x7F - a0;
    }
}
