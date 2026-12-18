#include "global.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 duel_id_pair_index[];
extern u8 duel_id_pairs[];
extern u8 debug_story_duels[];
extern u16 ScreenWork_[] asm("ScreenWork");
extern u16 SysState_[] asm("SysState");

void F_080E2DF4(s32, s32, u8);
void F_080E6D88(s32);

void Adds4RegistersInStackAndReturns(s32 a, s32 b, s32 c, s32 d);

void F_080E7998(s32 arg0, s32 arg1, u8 *arg2);

s32 F_080E75A8(s32 arg0);

s32 F_080E938C(void) {
    s32 r = 0;
    u16 *sys = SysState_;

    if (sys[0xA4] & 2) {
        ScreenWork_[1] = 0;
        r = 1;
        F_080E6D88(2);
    } else if (sys[0xA4] & 8) {
        ScreenWork_[1] = 1;
        r = 1;
        F_080E6D88(1);
    }
    return r;
}
