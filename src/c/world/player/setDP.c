#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

void SetDP(u32 points) {
    SaveData.duel_points = points;
    UpdateHeadChecksum();
}
