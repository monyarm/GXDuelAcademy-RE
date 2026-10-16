#include "global.h"

extern u32 SoundDriver;

void F_080F1040(s32 a0, u32 a1) {
    F_080F0F94();
    SoundDriver = a1;
}
