#include "global.h"

s32 BuildTargetListExec(u32, u32 mode, u8 *targets);
u32 TargetingModeFilter(u32 target, u32 mode, u32 seen);

struct TargetList
{
    u8 unk_0[3];
    u8 unk_3_0:3;
    u8 count:4;
    u8 unk_3_7:1;
    u16 targets[1];
};

/* the targets of a mode, one for each value TargetingModeFilter gives; 0 if there are none */
s32 BuildDedupedTargetList(u8 mode, struct TargetList *list) {
    u8 targets[16];
    s32 all = BuildTargetListExec(1, mode, targets);
    s32 count = 0;

    if (all > 0) {
        u32 seen = 0;
        s32 i;
        for (i = 0; i < all; i++) {
            u32 bits = TargetingModeFilter(targets[i], mode, seen);
            if (!(bits & seen)) {
                seen |= bits;
                list->targets[count] = targets[i];
                count++;
            }
        }
        list->count = count;
        return 1;
    }
    return 0;
}
