// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void StopSfx(void) {
    SoundDriver.flags |= SOUND_STOP_SFX;
}
