// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"
#include "game/sound_song.h"

void PlaySongWith(s32 song, const u16 *samples, s32 track, const u16 *instruments);

void PlaySongFromWith(s32 song, s32 frames, s32 track, const u16 *samples, const u16 *instruments) {
    struct SoundDriver *driver = &SoundDriver;
    u32 volume;

    BEGIN_SILENT_SONG(driver, volume, song, PlaySongWith(song, samples, track, instruments));
    while (--frames >= 0) UpdateTracks(driver);
    END_SILENT_SONG(driver, volume);
}
