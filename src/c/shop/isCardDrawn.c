#include "global.h"

s32 IsCardDrawn(u16 card, u16 *cards, u16 count) {
    s32 i;

    for (i = 0; i < count; i++) {
        if (cards[i] == card) return 1;
    }
    return 0;
}
