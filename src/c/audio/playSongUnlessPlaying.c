// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void PlaySong(u32 song);

void PlaySongUnlessPlaying(s32 song) {
    if (!(SoundDriver.flags & SOUND_SONG_PLAYING) || SoundDriver.song != song) PlaySong(song);
}
