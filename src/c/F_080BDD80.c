#include "global.h"
#include "structs/SaveData.h"
s32 GetFourthFriday(u32 year, u32 month);

/* the week of the month's 4th Friday has begun */
#define FOURTH_WEEK(year, month) (SaveData.week_day >= GetFourthFriday(year, month) - 5)

/* 1 if what `kind` names is open by now: 0..3 always, 4..10 from October to May, one a month */
s32 F_080BDD80(u16 kind) {
    if (FOURTH_WEEK(1, 6)) return 1;
    switch (kind) {
        case 0:
        case 1:
        case 2:
        case 3:
            return 1;
        case 4:
            if (FOURTH_WEEK(0, 10)) return 1;
            break;
        case 5:
            if (FOURTH_WEEK(0, 11)) return 1;
            break;
        case 6:
            if (FOURTH_WEEK(1, 1)) return 1;
            break;
        case 7:
            if (FOURTH_WEEK(1, 2)) return 1;
            break;
        case 8:
            if (FOURTH_WEEK(1, 3)) return 1;
            break;
        case 9:
            if (FOURTH_WEEK(1, 4)) return 1;
            break;
        case 10:
            if (FOURTH_WEEK(1, 5)) return 1;
            break;
    }
    return 0;
}
