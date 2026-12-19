#include "global.h"

extern u16 card_number_to_id[];
extern u32 same_name_cards;

s32 F_080DD684(u16 a0, u16 a1) {
    s32 v1;
    u32 v2;
    s32 v3;
    v1 = 0;
    v2 = 0;
    do {
        if (card_number_to_id[a0] == *((u16 *)&same_name_cards + (v2 << 1))) {
            if (v1 == a1) {
                v3 = (u16)CardIdToNumber(((u16 *)&same_name_cards + (v2 << 1))[1],
                                         (u16 *)&same_name_cards + (v2 << 1), v1, v2);
                return v3;
            } else {
                v1 = (u16)(v1 + 1);
            }
        }
        v2 = v2 + 1;
    } while (v2 <= 25);
    v3 = 0;
    return v3;
}
