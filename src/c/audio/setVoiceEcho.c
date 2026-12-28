#include "global.h"
#include "structs/Mixer.h"

void SetVoiceEcho(s32 index, s32 voice, s32 on) {
    struct EchoUnit *unit;
    u32 mask;
    s32 voices;
    if (index > 2) return;
    if (voice >= MIXER_VOICE_COUNT) return;
    unit = &EchoUnits[index];
    if (unit->buffer == NULL || voice < 0) {
        unit->active_voices = 0;
        unit->voices.all = 0;
        return;
    }
    mask = 1 << ((MIXER_VOICE_COUNT - 1 - voice) * 2);
    voices = unit->voices.bits.voices;
    voices |= mask;
    if (!on) voices &= ~mask;
    if (voices != 0) voices |= 0x40000000;
    unit->voices.all = voices;
}
