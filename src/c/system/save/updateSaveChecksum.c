#include "global.h"
#include "structs/SaveData.h"

void FastClearMemory(void *dst, s32 size);
void WriteSaveSignature(void);
s32 ComputeSaveChecksum(void);
s32 ComputeHeadChecksum(void);

void F_080E70B8(void);

void UpdateSaveChecksum(void) {
    WriteSaveSignature();
    SaveData.checksum = ComputeSaveChecksum();
}

void UpdateHeadChecksum(void);

s32 IsSaveChecksumValid(void);
