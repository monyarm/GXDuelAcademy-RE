// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"
#include "structs/SoundDriver.h"

void UpdateTracks(struct SoundDriver *driver);

void UpdateSound(void) {
    u32 off = (u16)(SoundDriver.flags & 0x2000);
    u32 sum, count;
    s32 average;

    if (off) return;
    UpdateTracks(&SoundDriver);
    count = MixerOutput.load_count;
    sum = MixerOutput.load_sum;
    average = 0;
    if (count != 0) average = Div(sum, count);
    MixerOutput.load_sum = 0;
    MixerOutput.load_count = 0;
    MixerOutput.last_load_sum = sum;
    MixerOutput.average_load = average;
}
