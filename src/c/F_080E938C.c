#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 duel_id_pair_index[];
extern u8 duel_id_pairs[];
extern u8 debug_story_duels[];
extern u16 ScreenWork_[] asm("ScreenWork");
extern u16 SysState_[] asm("SysState");

void PlaySfx(s32);

s32 F_080E938C(void) {
    s32 r = 0;
    u16 *sys = SysState_;

    if (sys[0xA4] & 2) {
        ScreenWork_[1] = 0;
        r = 1;
        PlaySfx(2);
    } else if (sys[0xA4] & 8) {
        ScreenWork_[1] = 1;
        r = 1;
        PlaySfx(1);
    }
    return r;
}
