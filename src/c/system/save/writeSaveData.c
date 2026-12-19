#include "global.h"

extern u32 SaveData;

void WriteSaveData(void) {
    IsHeadChecksumValid();
    UpdateSaveChecksum();
    WriteSramEx(&SaveData, 224 << 20, 24968);
}
