// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

/* the number of the song, or -1 */
s32 GetPlayingSong(void) {
    return SoundDriver.flags & SOUND_SONG_PLAYING ? SoundDriver.song : -1;
}
