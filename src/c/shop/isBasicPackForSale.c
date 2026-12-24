#include "global.h"
#include "packs.h"
#include "structs/SaveData.h"

s32 GetFourthFriday(u32 year, u32 month);

/* the week of the month's 4th Friday has begun */
#define FOURTH_WEEK(year, month) (SaveData.week_day >= GetFourthFriday(year, month) - 5)

/* 1 once a basic pack is for sale: the first four always, one more each month from October to May, all in June */
s32 IsBasicPackForSale(u16 pack) {
    if (FOURTH_WEEK(1, 6)) return 1;
    switch (pack) {
        case PACK_BASIC_1_A:
        case PACK_BASIC_1_B:
        case PACK_BASIC_2_A:
        case PACK_BASIC_2_B:
            return 1;
        case PACK_BASIC_3_A:
            if (FOURTH_WEEK(0, 10)) return 1;
            break;
        case PACK_BASIC_3_B:
            if (FOURTH_WEEK(0, 11)) return 1;
            break;
        case PACK_BASIC_4_A:
            if (FOURTH_WEEK(1, 1)) return 1;
            break;
        case PACK_BASIC_4_B:
            if (FOURTH_WEEK(1, 2)) return 1;
            break;
        case PACK_BASIC_1_C:
            if (FOURTH_WEEK(1, 3)) return 1;
            break;
        case PACK_BASIC_2_C:
            if (FOURTH_WEEK(1, 4)) return 1;
            break;
        case PACK_BASIC_3_C:
            if (FOURTH_WEEK(1, 5)) return 1;
            break;
    }
    return 0;
}
