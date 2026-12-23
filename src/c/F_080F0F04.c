// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void F_080F0F04(u32 a) {
    SoundDriver.flags |= 0x100;
    SoundDriver.unk_381 = 0;
    SoundDriver.unk_380 = a;
}
