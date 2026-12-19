#include "global.h"
#include "card_ids.h"

s32 ConditionSendToGraveyard(void) {
    if (ShowConfirmationPrompt(CARD_BANISHER_OF_THE_LIGHT, 255, 3, 1, 14, 1) != 0) {
        return 0;
    } else {
        return 1;
    }
}
