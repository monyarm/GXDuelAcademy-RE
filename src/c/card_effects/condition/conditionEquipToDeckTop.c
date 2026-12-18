// flags: -O1
#include "global.h"

// name: low confidence, shared by Horn of Light; Malevolent Nuzzler

s32 ConditionEquipToDeckTop(s32 *a0) {
    s32 v0;
    if ((*a0 & 523776) != 228 << 9) {
        v0 = 1;
    } else {
        v0 = (u16)F_08030280((u32)((u8)*a0 << 31) >> 31, (u32)((u16)*a0 << 23) >> 24, 250 << 1);
    }
    return v0;
}
