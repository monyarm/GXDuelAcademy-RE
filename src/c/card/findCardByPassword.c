#include "global.h"

extern u16 card_total_number;

s32 FindCardByPassword(u32 password) {
    s32 card;
    s32 result;
    card = 1;
    while (card <= (s32)card_total_number) {
        if (GetCardPassword((u16)card) == password) {
            result = (u16)card;
            return result;
        } else {
            card = card + 1;
        }
    }
    result = 0;
    return result;
}
