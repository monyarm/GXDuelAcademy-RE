#include "global.h"
#include "characters.h"
#include "flags.h"
#include "structs/StudentRankingScreen.h"

u16 GetFlag(u16 flag);

/* the character at a place of StudentRankingScreen.students */
u32 GetRankedCharacter(u16 place) {
    u32 character = 0;

    switch (place) {
        case 0:
        case 1:
        case 2:
        case 3:
        case 4:
        case 5:
        case 6:
        case 7:
            character = place;
            break;
        case 8:
            character = CHARACTER_JASMINE;
            break;
        case 9:
            character = CHARACTER_MINDY;
            break;
        case 10:
            character = CHARACTER_BRIER;
            break;
        case 11:
            character = CHARACTER_BEAUREGARD;
            break;
        case 12:
            character = CHARACTER_DAMON;
            break;
        case 13:
            character = GetFlag(FLAG_SAW_HEROES_SCOLDED) ? CHARACTER_BLAIR : CHARACTER_BLAIR_1;
            break;
        case 14:
            character = CHARACTER_GERARD;
            break;
    }
    return character;
}

/* the orders of the lists of scores: the highest first, the best rank first, and the first one for BinarySearch */
s32 CompareNumbers(const u16 *a, const u16 *b) {
    return *a - *b;
}

s32 CompareRanks(const struct RankedStudent *a, const struct RankedStudent *b) {
    return b->rank - a->rank;
}

s32 CompareNumbersBack(const u16 *a, const u16 *b) {
    return *b - *a;
}
