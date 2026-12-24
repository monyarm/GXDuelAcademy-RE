// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void StopSongAndSfx(void) {
    SoundDriver.flags |= SOUND_STOP_SONG | SOUND_STOP_SFX;
}
