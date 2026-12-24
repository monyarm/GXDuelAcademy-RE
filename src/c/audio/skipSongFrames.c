#include "global.h"
#include "structs/SoundDriver.h"

void PlaySongFrom(s32 song, s32 frames);
void UpdateTracks(struct SoundDriver *driver);

void SkipSongFrames(s32 frames) {
    if (frames < 0) {
        PlaySongFrom(-1, -frames);
    } else {
        struct SoundDriver *driver = &SoundDriver;
        while (--frames >= 0) UpdateTracks(driver);
    }
}
