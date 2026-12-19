#include "global.h"
#include "structs/DuelFieldState.h"

/* identical to F_08091E10 (matched), with its names changed by decompdecomp */
struct DFS
{
    u8 pad0[3];
    u8 m3;
    u8 pad1[0x27];
    u8 m2B[1];
};
extern struct DFS DuelFieldState_ asm("DuelFieldState");

struct PDD
{
    u8 pad0[0x1B];
    u8 f1B;
    u8 f1C;
    u8 pad1[0x2B08 - 0x1D];
};
extern struct PDD LifePoints[];

s32 F_0807D41C(void);
s32 F_0807B3B4(void);
s32 F_0807FEB4(void);
s32 F_0807DE38(u16);
s32 F_0807BCD4(u16);
s32 F_08080BE8(u16);
s32 F_0807DCE4(void);
s32 F_0807BBB4(void);
s32 F_08080A44(void);

u16 F_08091E50(void) {
    u16 var_r1;
    s32 var_r0;
    s32 temp_r0;
    var_r1 = 0;
    temp_r0 = (u32)(DuelFieldState_.m3 << 29) >> 30;
    switch (temp_r0) {
        case 0:
            var_r0 = F_0807D41C();
            break;
        case 1:
            var_r0 = F_0807B3B4();
            break;
        case 2:
            var_r0 = F_0807FEB4();
            break;
        default:
            goto done;
    }
    var_r1 = var_r0;
done:
    return var_r1;
}

s32 F_08091E90(u16 arg0, s32 arg1, s32 arg2);

u16 F_08091ED4(void);

void F_08091F78(s32 arg0);
