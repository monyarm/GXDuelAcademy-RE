#include "global.h"
#include "structs/SoundDriver.h"


void F_080F1040(s32 a0, u32 a1) {
    F_080F0F94();
    SoundDriver.unk_0 = a1;
}
