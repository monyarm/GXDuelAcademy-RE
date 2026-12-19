#include "global.h"

s32 CountCardInZones(u16 card, u32 a1, u16 players, u16 zones, u16 a4, u16 a5) {
    u8 sp12[4];
    return FindCardInZones(card, a1, players, zones, a4, a5, sp12);
}
