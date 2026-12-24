#include "global.h"
#include "structs/SoundDriver.h"

s32 GetSongPosition(void) {
    return SoundDriver.song_position;
}
