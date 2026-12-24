#include "global.h"
#include "structs/SoundDriver.h"

/* fades the song out; it goes on playing without a sound */
u32 FadeOutSong(u32 speed) {
    SoundDriver.target_volume = 0;
    SoundDriver.fade_speed = speed;
    return speed;
}
