// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

extern const u16 sound_rate_tune[5];
void *memcpy(void *dst, const void *src, u32 size);

/* for the rate the mixer runs at */
s32 ScaleSampleRate(s32 rate) {
    u16 tune[5];
    u8 kind;

    memcpy(tune, sound_rate_tune, sizeof(tune));
    kind = SoundDriver.mixer_rate;
    if (kind == 0) return rate;
    return tune[kind] * rate >> 12;
}
