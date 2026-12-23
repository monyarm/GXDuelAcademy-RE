#include "global.h"
#include "structs/SaveData.h"
s32 F_0807A050(u32 id);

/* the highest tier of timed duels that is open: the first with less than 70% won */
u32 F_080E6B7C(void) {
    u32 tier = 1, i;
    struct SaveData *save = &SaveData;

    for (;;) {
        s32 count = 0, won = 0;

        for (i = 0; i <= 99; i++) {
            if (F_0807A050(i) == tier) {
                count++;
                if (save->timed_duels[i].won) won++;
            }
        }
        if (count != 0 && Div(won * 100, count) < 70) break;
        tier++;
        if (tier > 4) break;
    }
    return tier;
}
