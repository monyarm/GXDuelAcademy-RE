#include "global.h"
#include "card_ids.h"

s32 ConditionFaceUpMonster(void) {
    if (CountCardInZones(CARD_LIGHT_OF_INTERVENTION, 255, 3, 32, 0x10E, 1) != 0) {
        return 0;
    } else {
        return 1;
    }
}
