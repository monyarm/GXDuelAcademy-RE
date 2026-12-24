// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* of a song, or of any for a negative number: 1 it plays, 2 it is requested, 0 neither */
s32 GetSongState(s32 song) {
    if (SoundDriver.flags & SOUND_SONG_PLAYING) {
        if (song < 0 || song == SoundDriver.song) return 1;
        return 0;
    }
    if ((s16)SoundDriver.requested_song >= 0 && (song < 0 || (s16)SoundDriver.requested_song == song))
        return 2;
    return 0;
}
