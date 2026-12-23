#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/DuelField.h"

s32 F_080111B8(void);

u32 F_08011228(void) {
    s32 location = F_080111B8();

    if (location != 255) return card_number_to_id[LOCATION_CARD(location).card];
    return 0;
}
