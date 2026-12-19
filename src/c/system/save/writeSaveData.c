#include "global.h"
#include "structs/SaveData.h"

void WriteSaveData(void) {
    IsHeadChecksumValid();
    UpdateSaveChecksum();
    WriteSramEx(&SaveData, 224 << 20, sizeof(SaveData));
}
