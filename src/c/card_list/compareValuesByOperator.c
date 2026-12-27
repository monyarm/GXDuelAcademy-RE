#include "global.h"

s32 CompareValuesByOperator(u16 op, u16 left, u16 right) {
    switch (op - 1) {
        case 0:
            if (left == right) return 1;
            break;
        case 1:
            if (left < right) return 1;
            break;
        case 2:
            if (left > right) return 1;
            break;
        case 3:
            if (left <= right) return 1;
            break;
        case 4:
            if (left >= right) return 1;
            break;
    }
    return 0;
}
