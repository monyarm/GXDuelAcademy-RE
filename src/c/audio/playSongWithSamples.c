#include "global.h"
#include "structs/SoundDriver.h"

void PlaySong(s32 song);

void PlaySongWithSamples(s32 song, const u16 *samples, u32 track) {
    PlaySong(song);
    SoundDriver.sample_list_track = track + 1;
    SoundDriver.requested_sample_list = samples;
}
