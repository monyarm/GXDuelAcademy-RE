#include "global.h"
#include "structs/SoundDriver.h"

void SetRequestedSongTempo(u16 tempo) {
    SoundDriver.requested_tempo = tempo;
}

void SetExtraSounds(const void *sfx, const void *samples) {
    SoundDriver.extra_sfx = sfx;
    SoundDriver.extra_samples = samples;
}
