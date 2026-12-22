#include "global.h"
#include "structs/SoundDriver.h"
void PlaySong(u32);
void F_080F0E64(u32 a0, u32 a1, s32 a2, u32 a3) {
    struct SoundDriver *sd;
    PlaySong(a0);
    sd = &SoundDriver;
    if (a2 > 3) {
        sd->unk_38B = a2 + 1;
        sd->unk_8 = a1;
    }
    sd->unk_10 = a3;
}
