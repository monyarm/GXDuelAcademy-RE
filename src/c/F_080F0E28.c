#include "global.h"
#include "structs/SoundDriver.h"

void F_080F0E28(s32 a0, u32 a1, u32 a2) {
    F_080F0DA0();
    SoundDriver.unk_38B = a2 + 1;
    SoundDriver.unk_8 = a1;
}
