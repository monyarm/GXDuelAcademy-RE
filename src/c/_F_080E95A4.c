#include "global.h"
#include "structs/SaveData.h"

s32 F_080E95A4(void) {
    s32 i;
    for (i = 0; i <= 49; i++) {
        if (!SaveData.puzzles[i].won) return 0;
    }
    return 1;
}
