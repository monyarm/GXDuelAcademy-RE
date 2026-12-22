#include "global.h"
#include "structs/SoundDriver.h"

void F_080F1CD4(u16 a0) {
    SoundDriver.unk_374 = a0;
}
asm(".byte 0x01,0x4a,0xd0,0x61,0x11,0x62,0x70,0x47");
asm(".word 0x03000B48");
