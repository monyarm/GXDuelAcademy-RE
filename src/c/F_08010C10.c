#include "global.h"
#include "game/duel.h"

s32 F_08010C10(u32 zone, u16 a, u16 b) {
    u32 mask = 6;

    if (!a) mask = 7;
    if (!b) mask |= 8;
    return CountCardInZones(0, 255, (u16)(1 << zone), 1, mask, 0);
}
