#include "global.h"
#include "structs/SoundDriver.h"

void PlaySongFrom(s32 song, s32 frames);

void FadeInSongFrom(u32 song, u32 frames, u32 speed) {
    struct SoundDriver *driver = &SoundDriver;

    PlaySongFrom(song, frames);
    driver->fade_speed = speed;
    driver->target_volume = 16;
    driver->volume.part.whole = 0;
    driver->volume.part.fraction = 0;
}
