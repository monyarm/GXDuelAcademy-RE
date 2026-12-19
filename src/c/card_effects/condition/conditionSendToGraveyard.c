#include "global.h"

s32 ConditionSendToGraveyard(void) {
    if (ShowConfirmationPrompt(4914, 255, 3, 1, 14, 1) != 0) {
        return 0;
    } else {
        return 1;
    }
}
