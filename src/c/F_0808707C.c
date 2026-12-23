#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"

s32 F_0808707C(void) {
    s32 v0;
    s32 v1;
    u8 *p0;
    p0 = (u8 *)&CardListScreen;
    v0 = (u32)(p0[6168] << 26) >> 27;
    switch (v0) {
        case 1:
            PushCardListCommand(35, 0, 0, 0);
            return 1;
        case 9:
            PushCardListCommand(1, 0, 0, 0);
            if ((1 & p0[6156]) != 0) {
                PlaySfx(SOUND_ERROR);
            } else {
                PlaySfx(SOUND_CANCEL);
            }
            return 1;
        case 2:
            v1 = 22;
            PushCardListCommand(v1, 0, 0, 0);
            PlaySfx(SOUND_CANCEL);
            return 1;
        case 4:
            PushCardListCommand(29, 0, 0, 0);
            v1 = 19;
            PushCardListCommand(v1, 0, 0, 0);
            PlaySfx(SOUND_CANCEL);
            return 1;
        default:
            return 0;
    }
}
