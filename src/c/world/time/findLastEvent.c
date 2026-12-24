#include "global.h"
#include "structs/SaveData.h"
/* the last recorded day between two dates with this value; 0 if there is none */
u32 FindLastEvent(u32 from, u32 to, u32 value) {
    u32 i = SaveData.unk_5B04 & 0x7FFF;

    if (i == 0) return 0;
    do {
        u32 index = i;
        u32 day = SaveData.days[i].day;

        i--;
        if (day >= from && day <= to && SaveData.days[index].script == value &&
            SaveData.days[index].unk_3_7 != 1)
            return index;
    } while (i != 0);
    return 0;
}
