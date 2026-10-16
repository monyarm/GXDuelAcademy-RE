#include "global.h"

void F_080F1B5C(s32 a0) {
    if (a0 < 0) {
        F_080F1B00(0);
        F_080F1B00(1);
        F_080F1B00(2);
    } else {
        F_080F1B00(a0);
    }
}
