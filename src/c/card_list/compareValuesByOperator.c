#include "global.h"

s32 CompareValuesByOperator(u16 a0, u16 a1, u16 a2) {
    switch (a0 - 1) {
        case 0:
            if (a1 == a2) return 1;
            break;
        case 1:
            if (a1 < a2) return 1;
            break;
        case 2:
            if (a1 > a2) return 1;
            break;
        case 3:
            if (a1 <= a2) return 1;
            break;
        case 4:
            if (a1 >= a2) return 1;
            break;
    }
    return 0;
}
