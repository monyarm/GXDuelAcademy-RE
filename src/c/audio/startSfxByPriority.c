// compiler: agbcc
#include "global.h"
#include "structs/SfxDirect.h"
#include "structs/SoundDriver.h"

void StartSfx(s32 sound);

#define PRIORITY(sfx) (*(const s32 *)(sfx)->params & 255)

/* unless one of a higher priority is requested already */
void StartSfxByPriority(s32 sound) {
    s32 requested = SoundDriver.requested_sfx;

    if (requested >= 0) {
        const struct SfxDirect *sfx = &sfx_direct_table[sound & 0xFFF];
        s32 priority = PRIORITY(sfx);

        sfx = &sfx_direct_table[requested & 0xFFF];
        if (priority < PRIORITY(sfx)) return;
    }
    StartSfx(sound);
}
