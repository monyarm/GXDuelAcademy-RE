#include "global.h"

s32 ConditionFaceUpMonster(void) {
    if (ShowConfirmationPrompt(4957, 255, 3, 32, 135 << 1, 1) != 0) {
        return 0;
    } else {
        return 1;
    }
}
