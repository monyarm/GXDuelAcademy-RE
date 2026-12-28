// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void FadeOutAndStopSong(u32 speed) {
    SoundDriver.flags |= 0x100;
    SoundDriver.target_volume = 0;
    SoundDriver.fade_speed = speed;
}
