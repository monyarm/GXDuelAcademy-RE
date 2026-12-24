// compiler: agbcc
#include "global.h"
#include "structs/SfxSlot.h"
#include "structs/SoundDriver.h"

/* 0 (left) to 127 (right) */
void SetPcmSfxPan(s32 sound, s32 pan) {
    struct SfxSlot *p;
    s32 right, left;
    s32 i;

    if (pan <= 63) {
        right = pan;
        left = 63;
    } else {
        right = 63;
        left = 127 - pan;
    }
    /* probable bug: only 4 slots are left there */
    for (p = &SfxSlots[4], i = 0; i < 8; p++, i++)
        if (p->flags & SFX_PLAYING && p->sound == sound) {
            p->volume_right = right;
            p->volume_left = left;
            p->changed |= 0x80;
        }
}
