#include "global.h"
#include "structs/SaveData.h"
void UpdateHeadChecksum(void);
void ClearFlag(enum Flag flag) {
    u32 idx = flag / 16;
    u32 bit = flag & 15;
    SaveData.flags[idx] &= ~MASK_BIT(bit);
    UpdateHeadChecksum();
}
