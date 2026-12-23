#include "global.h"
#include "audio_ids.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u16 ScreenWork_[] asm("ScreenWork");
extern u16 SysState_[] asm("SysState");

void PlaySfx(s32);

s32 F_080E938C(void) {
    s32 r = 0;
    u16 *sys = SysState_;

    if (sys[0xA4] & 2) {
        ScreenWork_[1] = 0;
        r = 1;
        PlaySfx(SOUND_CANCEL);
    } else if (sys[0xA4] & 8) {
        ScreenWork_[1] = 1;
        r = 1;
        PlaySfx(SOUND_CONFIRM);
    }
    return r;
}
