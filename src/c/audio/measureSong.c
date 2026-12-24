// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"
#include "game/sound_song.h"

/* in frames, until it ends or jumps back */
s32 MeasureSong(s32 song) {
    struct SoundDriver *driver = &SoundDriver;
    u32 volume;
    s32 length;

    BEGIN_SILENT_SONG(driver, volume, song, PlaySong(song));
    do {
        UpdateTracks(driver);
    } while (!(driver->flags & SOUND_SONG_STARTED) || driver->song_position == 0);
    do {
        length = driver->song_position;
        UpdateTracks(driver);
    } while (driver->song_position >= length && driver->flags & SOUND_SONG_PLAYING);
    RequestSongStop();
    RUN_UNTIL_SONG_STOPS(driver);
    END_SILENT_SONG(driver, volume);
    return length;
}
