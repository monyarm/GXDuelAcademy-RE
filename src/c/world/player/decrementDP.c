#include "global.h"
#include "structs/SaveData.h"

void DecrementDP(u32 amount) {
    if (SaveData.duel_points > amount) {
        SaveData.duel_points = SaveData.duel_points - amount;
    } else {
        SaveData.duel_points = 0;
    }
    UpdateHeadChecksum();
    return;
}
