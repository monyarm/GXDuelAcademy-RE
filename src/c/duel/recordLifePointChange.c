#include "global.h"
#include "structs/DuelProgress.h"

/* keeps the balance of life points between the players, at most 8000 either way */
void RecordLifePointChange(u32 player, s32 amount) {
    if (player) {
        if (DuelProgress.life_point_balance - amount > -8000) DuelProgress.life_point_balance -= amount;
        else DuelProgress.life_point_balance = -8000;
    } else {
        if (DuelProgress.life_point_balance + amount < 8000) DuelProgress.life_point_balance += amount;
        else DuelProgress.life_point_balance = 8000;
    }
}
