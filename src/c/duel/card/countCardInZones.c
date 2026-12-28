#include "global.h"

s32 CountCardInZones(u16 card, u32 exclude, u16 players, u16 zones, u16 states, u16 first_only) {
    u8 found[4];
    return FindCardInZones(card, exclude, players, zones, states, first_only, found);
}
