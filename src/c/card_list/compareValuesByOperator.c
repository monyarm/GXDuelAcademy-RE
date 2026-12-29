#include "global.h"
#include "game/trunk_filter.h"

s32 CompareValuesByOperator(Comparison16 op, u16 left, u16 right) {
    switch (op) {
        case COMPARE_EQUAL:
            if (left == right) return 1;
            break;
        case COMPARE_LESS:
            if (left < right) return 1;
            break;
        case COMPARE_GREATER:
            if (left > right) return 1;
            break;
        case COMPARE_AT_MOST:
            if (left <= right) return 1;
            break;
        case COMPARE_AT_LEAST:
            if (left >= right) return 1;
            break;
    }
    return 0;
}
