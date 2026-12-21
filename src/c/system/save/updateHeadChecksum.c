#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void) {
    WriteSaveSignature();
    SaveData.head_checksum = ComputeHeadChecksum();
}
