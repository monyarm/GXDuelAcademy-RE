#include "global.h"
#include "structs/Mixer.h"
#include "structs/SoundDriver.h"
extern const u16 sound_rate_scale[5];

void SetEchoDelay(s32 index, s32 delay, s32 now) {
    struct EchoUnit *unit = &EchoUnits[index];
    if (unit->buffer == NULL) {
        unit->base_delay = 127;
        unit->next_delay = 127;
        return;
    }
    if (now) {
        unit->next_delay = delay;
        unit->base_delay = delay;
    }
    unit->delay = sound_rate_scale[SoundDriver.mixer_rate] * delay >> 12 << 1;
}
