// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"
#include "structs/SoundDriver.h"

extern const u32 sound_timer_reload[5];
extern const u16 sound_rate_scale[5];

void SetMixerRate(u32 rate) {
    struct EchoUnit *unit;
    const u16 *scale;
    s32 i;

    if (rate > 4) rate = 0;
    SoundDriver.mixer_rate = rate;
    *(vu32 *)&REG_TM0CNT_L = 0;
    *(vu32 *)&REG_TM0CNT_L = sound_timer_reload[rate] | (TMCNT_ENABLE << 16);
    unit = EchoUnits;
    scale = &sound_rate_scale[rate];
    for (i = 0; i < 3; unit++, i++) unit->delay = unit->base_delay * *scale >> 12 << 1;
}
