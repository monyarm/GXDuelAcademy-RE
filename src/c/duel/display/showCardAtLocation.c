#include "global.h"
#include "game/duel.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

u32 F_0800F6E0(u32 location);

/* starts showing the card at a location; LOCATION_NONE only forgets the last one */
void ShowCardAtLocation(u16 location) {
    DuelState.location = location;
    if (location != 0xFF) {
        DuelState.unk_42C_5 = LOCATION_CARD(location).card;
        DuelState.unk_430 = F_0800F6E0(location);
        DuelState.unk_434_4 = 1;
        DuelState.unk_434_5 = 0;
        DuelState.unk_434_12 = 0;
        DuelState.unk_434_0 = 0;
        DuelState.unk_0_0 = 4;
    }
}
