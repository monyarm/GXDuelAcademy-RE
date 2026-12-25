#include "global.h"

u16 IsHeadChecksumValid(void);
void WriteSaveData(void);

s32 SaveGame(void) {
    s32 saved;

    if (!IsHeadChecksumValid()) {
        saved = 0;
    } else {
        WriteSaveData();
        saved = 1;
    }
    return saved;
}
