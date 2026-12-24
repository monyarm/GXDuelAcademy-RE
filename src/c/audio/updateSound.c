// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"
#include "structs/SoundDriver.h"

void UpdateTracks(struct SoundDriver *driver);

struct Load
{
    u8 pad[64];
    u16 sum, count, last_sum, average;
};
extern struct Load Load asm("MixedSamples");

void UpdateSound(void) {
    u32 off = (u16)(SoundDriver.flags & 0x2000);
    u32 sum, count;
    s32 average;

    if (off) return;
    UpdateTracks(&SoundDriver);
    count = Load.count;
    sum = Load.sum;
    average = 0;
    if (count != 0) average = Div(sum, count);
    Load.sum = 0;
    Load.count = 0;
    Load.last_sum = sum;
    Load.average = average;
}
