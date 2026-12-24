#include "global.h"
#include "structs/SoundDriver.h"

void PlaySong(s32 song);

/* a `track` of the GB channels has no samples to replace */
void PlaySongWith(s32 song, const u16 *samples, s32 track, const u16 *instruments) {
    struct SoundDriver *driver;

    PlaySong(song);
    driver = &SoundDriver;
    if (track > 3) {
        driver->sample_list_track = track + 1;
        driver->requested_sample_list = samples;
    }
    driver->requested_instruments = instruments;
}
