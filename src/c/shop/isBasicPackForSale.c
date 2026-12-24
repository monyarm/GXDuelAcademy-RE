#include "global.h"
#include "packs.h"
#include "structs/SaveData.h"

s32 GetFourthFriday(u32 year, u32 month);

/* the month's year of the school year and number */
#define OCTOBER  0, 10
#define NOVEMBER 0, 11
#define JANUARY  1, 1
#define FEBRUARY 1, 2
#define MARCH    1, 3
#define APRIL    1, 4
#define MAY      1, 5
#define JUNE     1, 6

/* the week of the month's 4th Friday has begun */
#define FOURTH_WEEK(month) (SaveData.today >= GetFourthFriday(month) - 5)

/* the first four always, one more each month from October to May, all in June */
s32 IsBasicPackForSale(u16 pack) {
    if (FOURTH_WEEK(JUNE)) return 1;
    switch (pack) { BASIC_PACK_SALE_CASES }
    return 0;
}
