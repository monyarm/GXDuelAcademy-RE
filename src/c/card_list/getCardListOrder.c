#include "global.h"

extern s32 card_list_sorts[];

s32 GetCardListOrder(u32 key, u32 order) {
    if (order == 0) {
        if (key <= 11) {
            if (card_list_sorts[key] == 0) {
                return 0;
            } else {
                order = card_list_sorts[key];
            }
        } else {
            return 0;
        }
    }
    return order;
}
