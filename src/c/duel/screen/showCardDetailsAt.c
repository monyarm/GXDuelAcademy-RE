#include "global.h"
#include "structs/DuelState.h"

void ShowCardDetailsAt(u8 location) {
    DuelState.details_location = location;
    DuelState.details_step = 0;
    DuelState.overlay = OVERLAY_CARD_DETAILS;
}
