#include "global.h"
#include "card_ids.h"

s32 ConditionFaceUpMonster(void) {
    if (ShowConfirmationPrompt(CARD_LIGHT_OF_INTERVENTION, 255, 3, 32, 135 << 1, 1) != 0) {
        return 0;
    } else {
        return 1;
    }
}
