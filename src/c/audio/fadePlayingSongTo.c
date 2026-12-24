#include "global.h"
#include "structs/SoundDriver.h"

/* returns the song, -1 when there is nothing to change */
s32 FadePlayingSongTo(u32 volume) {
    if (SoundDriver.flags & SOUND_SONG_PLAYING && SoundDriver.target_volume != volume) {
        SoundDriver.flags |= 0x400;
        SoundDriver.target_volume = volume;
        SoundDriver.fade_speed = 64;
        return SoundDriver.song;
    }
    return -1;
}
