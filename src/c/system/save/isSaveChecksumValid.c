#include "global.h"
#include "structs/SaveData.h"

s32 ComputeSaveChecksum(void);

s32 IsSaveChecksumValid(void) {
    u16 v = (u16)ComputeSaveChecksum();
    u16 cur = SaveData.checksum;
    s32 result = 0;

    if (v == cur) {
        result = 1;
    }
    return result;
}
