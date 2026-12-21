#include "global.h"
#include "structs/SaveData.h"

void UpdateHeadChecksum(void);

void SetDP(u32 a0) {
    SaveData.duel_points = a0;
    UpdateHeadChecksum();
}
