#include "global.h"

struct DuelProgress
{
    u8 pad[0xC];
    u16 val;
};
extern struct DuelProgress DuelProgress;

void F_0801F3B4(s32 arg0, s32 arg1) {
    if (arg0 != 0) {
        if ((s32)(s16)DuelProgress.val - arg1 > -0x1F40) {
            DuelProgress.val = DuelProgress.val - arg1;
        } else {
            DuelProgress.val = -0x1F40;
        }
    } else {
        if ((s32)(s16)DuelProgress.val + arg1 <= 0x1F3F) {
            DuelProgress.val = DuelProgress.val + arg1;
        } else {
            DuelProgress.val = 0x1F40;
        }
    }
}
