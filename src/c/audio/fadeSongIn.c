// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void FadeSongIn(u32 speed) {
    SoundDriver.flags &= ~0x100;
    SoundDriver.target_volume = 16;
    SoundDriver.fade_speed = speed;
}
