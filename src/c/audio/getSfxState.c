// compiler: agbcc
#include "global.h"
#include "structs/SfxSlot.h"
#include "structs/SoundDriver.h"

/* 1 it plays, 2 it is requested, 0 neither; a negative number: any sound */
s32 GetSfxState(s32 sound) {
    struct SfxSlot *p = SfxSlots;
    s32 i;

    if (sound < 0) {
        for (i = 8; i != 0; p++, i--)
            if (p->flags & SFX_PLAYING) return 1;
        if (SoundDriver.requested_sfx >= 0) return 2;
        return 0;
    }
    for (i = 8; i != 0; p++, i--)
        if (p->flags & SFX_PLAYING && p->sound == sound) return 1;
    if (SoundDriver.requested_sfx == sound) return 2;
    return 0;
}
