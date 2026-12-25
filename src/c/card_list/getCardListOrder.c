#include "global.h"

extern s32 card_list_sorts[];

s32 GetCardListOrder(u32 a0, u32 a1) {
    if (a1 == 0) {
        if (a0 <= 11) {
            if (card_list_sorts[a0] == 0) {
                return 0;
            } else {
                a1 = card_list_sorts[a0];
            }
        } else {
            return 0;
        }
    }
    return a1;
}
