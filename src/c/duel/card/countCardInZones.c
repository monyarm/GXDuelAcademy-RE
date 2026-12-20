#include "global.h"

s32 CountCardInZones(u16 card, u32 exclude, u16 players, u16 zones, u16 states, u16 a5) {
    u8 sp12[4];
    return FindCardInZones(card, exclude, players, zones, states, a5, sp12);
}
