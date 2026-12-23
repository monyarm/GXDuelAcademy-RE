#include "global.h"
#include "structs/SaveData.h"

void IncrementDP(u32 points) {
    if (SaveData.duel_points + points <= DUEL_POINTS_MAX - 1) {
        SaveData.duel_points += points;
    } else {
        SaveData.duel_points = DUEL_POINTS_MAX;
    }
    UpdateHeadChecksum();
}
