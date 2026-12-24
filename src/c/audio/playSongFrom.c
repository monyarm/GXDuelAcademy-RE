// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"
#include "game/sound_song.h"

/* runs the first `frames` of the song without a sound; a negative number: none, what played ends */
void PlaySongFrom(s32 song, s32 frames) {
    struct SoundDriver *driver = &SoundDriver;
    u32 volume;

    BEGIN_SILENT_SONG(driver, volume, song, PlaySong(song));
    while (--frames >= 0) UpdateTracks(driver);
    END_SILENT_SONG(driver, volume);
}
