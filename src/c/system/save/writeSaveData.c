#include "global.h"
#include "structs/SaveData.h"

void WriteSaveData(void) {
    IsHeadChecksumValid();
    UpdateSaveChecksum();
    WriteSramEx(&SaveData, (u32)&SRAM, sizeof(SaveData));
}
