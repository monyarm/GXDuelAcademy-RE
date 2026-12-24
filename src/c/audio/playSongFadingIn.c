// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void RequestSong(u32 song, u32 fade_in_speed);

void PlaySongFadingIn(u32 song, u32 speed) {
    RequestSong(song, speed);
}

s32 IsSongPlaying(s32 song) {
    if (SoundDriver.flags & SOUND_SONG_PLAYING) return SoundDriver.song == song;
    return 0;
}
