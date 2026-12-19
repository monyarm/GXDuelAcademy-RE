#include "global.h"
#include "structs/SaveData.h"

void DecrementDP(u32 a0) {
    if (SaveData.duel_points > a0) {
        SaveData.duel_points = SaveData.duel_points - a0;
    } else {
        SaveData.duel_points = 0;
    }
    UpdateHeadChecksum();
    return;
}
