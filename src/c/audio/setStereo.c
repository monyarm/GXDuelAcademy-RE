// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

#define BOTH_SIDES  0x3300 /* FIFO A and B each left and right */
#define SPLIT_SIDES 0x2100 /* one of them on each side */

/* returns what it was */
s32 SetStereo(s32 on) {
    u32 old = SoundDriver.flags & SOUND_STEREO;
    u32 control;

    if (old) old = 1;
    control = *(u16 *)&REG_SOUNDCNT_H;
    if (!on) {
        REG_SOUNDCNT_H = control | BOTH_SIDES;
        SoundDriver.flags &= ~SOUND_STEREO;
    } else {
        control &= ~BOTH_SIDES;
        REG_SOUNDCNT_H = control | SPLIT_SIDES;
        SoundDriver.flags |= SOUND_STEREO;
    }
    return old;
}
