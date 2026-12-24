#include "global.h"
#include "structs/SoundDriver.h"

void PlaySongFrom(s32, s32);
void UpdateTracks(u32);

void F_080F18C4(s32 a0) {
    if (a0 < 0) {
        PlaySongFrom(-1, -a0);
    } else {
        struct SoundDriver *p = &SoundDriver;

        while (--a0 >= 0) UpdateTracks((u32)p);
    }
}
