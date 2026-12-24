#include "global.h"

extern u32 ai_special_bank;
extern u16 card_number_to_id[];

s32 FindBanishRow(u16 a0) {
    u32 v1;
    s32 v2;
    v2 = -1;
    v1 = 0;
    do {
        if (*((u16 *)&ai_special_bank + (v1 << 2)) == card_number_to_id[a0]) v2 = v1;
        v1 = v1 + 1;
    } while (v2 == -1 && v1 <= 11);
    return v2;
}
