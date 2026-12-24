#include "global.h"
#include "structs/DuelField.h"

s32 CountLinkedCardsNamed(u32 location, u32, u32, u32);

/* 255 without one */
u32 FindMonsterLinkedTo(u32 player, u16 a) {
    s32 zone;

    for (zone = 0; zone <= 4; zone++) {
        u8 location = DUEL_FIELD->select.field[player][zone];

        if (location != 255 && CountLinkedCardsNamed(location, a, 1, 2)) return location;
    }
    return 255;
}
