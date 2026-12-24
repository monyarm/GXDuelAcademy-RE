// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"
#include "game/sound_song.h"

void F_080F0E64(s32 song, u32 a1, s32 a2, u32 a3);

void F_080F176C(s32 song, s32 frames, s32 a2, u32 a3, u32 a4) {
    struct SoundDriver *driver = &SoundDriver;
    u32 volume;

    BEGIN_SILENT_SONG(driver, volume, song, F_080F0E64(song, a3, a2, a4));
    while (--frames >= 0) UpdateTracks(driver);
    END_SILENT_SONG(driver, volume);
}
