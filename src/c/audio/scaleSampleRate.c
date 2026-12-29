// compiler: agbcc
#include "global.h"
#include "game/sample.h"

/* ScaleToMixerRate; the inline function gives other code here */
s32 ScaleSampleRate(s32 rate) {
    u16 tune[5];
    u8 kind;

    memcpy(tune, sound_rate_tune, sizeof(tune));
    kind = SoundDriver.mixer_rate;
    if (kind == 0) return rate;
    return tune[kind] * rate >> 12;
}
