#include "global.h"
#include "structs/SaveData.h"

void WriteSaveSignature(void);
s32 ComputeSaveChecksum(void);

void UpdateSaveChecksum(void) {
    WriteSaveSignature();
    SaveData.checksum = ComputeSaveChecksum();
}
