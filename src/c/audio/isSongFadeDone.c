// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

s32 IsSongFadeDone(void) {
    struct SoundDriver *driver = &SoundDriver;
    s32 done = 0;

    if (((u8 *)&driver->volume)[1] == driver->target_volume) done = 1;
    return done;
}
