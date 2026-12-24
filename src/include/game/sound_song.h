#ifndef GAME_SOUND_SONG_H
#define GAME_SOUND_SONG_H

/* running the song without waiting for the frames, while UpdateSound is held */

#include "global.h"
#include "structs/SoundDriver.h"

void UpdateTracks(struct SoundDriver *driver);
void PlaySong(s32 song);
void StartSong(void);

static inline void RequestSongStop(void) {
    SoundDriver.flags |= SOUND_STOP_SONG;
}

#define RUN_UNTIL_SONG_STOPS(driver) \
    while (driver->flags & (SOUND_STOP_SONG | SOUND_SONG_PLAYING)) UpdateTracks(driver)

/* ends the song that plays; a `song` that is not negative starts without a sound, by `play` */
#define BEGIN_SILENT_SONG(driver, volume, song, play) \
    driver->flags |= SOUND_PAUSED;                    \
    RequestSongStop();                                \
    RUN_UNTIL_SONG_STOPS(driver);                     \
    volume = driver->target_volume;                   \
    if (song >= 0) {                                  \
        play;                                         \
        StartSong();                                  \
        driver->target_volume = 0;                    \
        driver->volume.fixed = 0;                     \
        volume = 16;                                  \
    }

#define END_SILENT_SONG(driver, volume) \
    driver->target_volume = volume;     \
    driver->flags &= ~SOUND_PAUSED

#endif
