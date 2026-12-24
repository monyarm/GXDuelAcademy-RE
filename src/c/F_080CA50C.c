#include "global.h"
#include "structs/TextState.h"

u16 GetFlag(u16 flag);

struct RankingRecord
{
    u16 number;
    u16 unk_2;
    u16 rank;
};

u32 F_080CA50C(u16 index) {
    u32 result = 0;

    switch (index) {
        case 0:
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
            result = index;
            break;
        case 8:
            result = 12;
            break;
        case 9:
            result = 13;
            break;
        case 10:
            result = 14;
            break;
        case 11:
            result = 15;
            break;
        case 12:
            result = 17;
            break;
        case 13:
            result = GetFlag(10) ? 19 : 20;
            break;
        case 14:
            result = 21;
            break;
    }
    return result;
}

/* the orders of the lists of scores: the highest first, the best rank first, and the first one for BinarySearch */
s32 CompareNumbers(const struct RankingRecord *a, const struct RankingRecord *b) {
    return a->number - b->number;
}

s32 CompareRanks(const struct RankingRecord *a, const struct RankingRecord *b) {
    return b->rank - a->rank;
}

s32 CompareNumbersBack(const struct RankingRecord *a, const struct RankingRecord *b) {
    return b->number - a->number;
}
