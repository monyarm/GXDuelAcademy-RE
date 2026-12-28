#include "global.h"
#include "structs/SaveData.h"

s32 ComputeHeadChecksum(void);

s32 IsHeadChecksumValid(void) {
    u16 checksum = (u16)ComputeHeadChecksum();
    u16 cur = SaveData.head_checksum;
    s32 result = 0;

    if (checksum == cur) {
        result = 1;
    }
    return result;
}
