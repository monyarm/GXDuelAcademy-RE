#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

void SetFlag(u32 a0) {
    u32 idx = a0 / 16;
    u32 bit = a0 & 15;
    SaveData.flags[idx] |= MASK_BIT(bit);
    UpdateHeadChecksum();
}
