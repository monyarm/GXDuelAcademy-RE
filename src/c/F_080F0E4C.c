#include "global.h"
#include "structs/SoundDriver.h"

void F_080F0E4C(s32 a0, u32 a1) {
    PlaySong();
    SoundDriver.unk_10 = a1;
}
