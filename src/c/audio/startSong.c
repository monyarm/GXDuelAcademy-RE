// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void StartRequestedSfx(void);

struct SongRecord
{
    u16 data_low; /* the address of its data */
    u16 data_high;
    u16 tracks[SONG_TRACK_COUNT]; /* from data on */
};
extern const struct SongRecord song_table[];

/* the requested sound effect and song; another song that plays fades out first */
void StartSong(void) {
    struct SoundDriver *driver;
    s32 n; /* the song, then a track */
    struct SongTrack *track;
    const u16 *offset;

    StartRequestedSfx();
    driver = &SoundDriver;
    n = driver->requested_song;
    if (n < 0) return;
    if (driver->flags & SOUND_SONG_PLAYING && driver->song != driver->requested_song) {
        driver->fade_speed = 16;
        if (driver->volume.part.whole != 0) {
            driver->target_volume = 0;
            return;
        }
    }
    if (driver->fade_in_speed == 0) {
        driver->volume.part.whole = 16;
        driver->target_volume = 16;
    } else {
        driver->fade_speed = driver->fade_in_speed;
        driver->target_volume = 16;
    }
    driver->volume.part.fraction = 0;
    driver->song = driver->requested_song;
    driver->requested_song = -1;
    driver->flags |= 0x1000;
    track = driver->tracks;
    offset = (const u16 *)&song_table[n];
    driver->song_data = (const u8 *)(offset[0] | offset[1] << 16);
    offset += 2;
    for (n = 0; n < SONG_TRACK_COUNT; track++, n++) {
        track->flags = 0xC0;
        track->position = *offset;
        track->next_sample = 0;
        offset++;
    }
    n = driver->sample_list_track - 1;
    if (n >= 0) driver->tracks[n].next_sample = 1;
    driver->sample_list = driver->requested_sample_list;
    driver->requested_sample_list = NULL;
    driver->instruments = driver->requested_instruments;
    driver->requested_instruments = NULL;
    driver->tempo = driver->requested_tempo;
    driver->requested_song = -1;
    driver->flags |= SOUND_SONG_PLAYING;
    driver->flags &= ~(0x1000 | SOUND_SONG_STARTED) & 0xFFFF;
}
