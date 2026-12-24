// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* -1 for none */
s32 GetPlayingSong(void) {
    return SoundDriver.flags & SOUND_SONG_PLAYING ? SoundDriver.song : -1;
}
