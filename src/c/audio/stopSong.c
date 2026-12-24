// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void StopSong(void) {
    SoundDriver.flags |= SOUND_STOP_SONG;
}
