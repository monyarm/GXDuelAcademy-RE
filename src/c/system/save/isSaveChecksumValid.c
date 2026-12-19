#include "global.h"
#include "structs/SaveData.h"

void FastClearMemory(void *dst, s32 size);
void WriteSaveSignature(void);
s32 ComputeSaveChecksum(void);
s32 ComputeHeadChecksum(void);

void F_080E70B8(void);

void UpdateSaveChecksum(void);

void UpdateHeadChecksum(void);

s32 IsSaveChecksumValid(void) {
    u16 v = (u16)ComputeSaveChecksum();
    u16 cur = SaveData.checksum;
    s32 result = 0;

    if (v == cur) {
        result = 1;
    }
    return result;
}
