#include "global.h"
#include "structs/SaveData.h"
u32 FindLastEvent(u32 from, u32 to, u32 value);

u32 RefusesAppointment(s32 character, u32 period, s32 kind) {
    u32 found = 0;
    u32 i;

    if ((kind == 6 && (i = FindLastEvent(64, 71, 0x27B)) != 0) ||
        (RANK_BELOW(SaveData.player.rank, RANK_AVERAGE_DUELIST) && (u32)(kind - 5) <= 2))
        return 1;
    for (i = 1; i < (SaveData.day_count & DAY_COUNT_MASK); i++) {
        if (SaveData.days[i].day == character + 64 && SaveData.days[i].period == period &&
            SaveData.days[i].busy != 0) {
            found |= 1;
            break;
        }
    }
    return found;
}
