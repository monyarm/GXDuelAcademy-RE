#include "global.h"
#include "card_ids.h"
#include "game/duel.h"

s32 CountCardInZones(CardId16 card, u32 exclude, u16 players, ZoneMask16 zones, CardStateMask16 states,
                     u16 first_only) {
    u8 found[4];
    return FindCardInZones(card, exclude, players, zones, states, first_only, found);
}
