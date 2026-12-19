#include "global.h"

extern s32 card_stats[];
extern u16 card_total_number;
extern u16 card_number_to_id[];

u32 F_080DD830(u32 a0);

void *F_080DD78C(u16 a0);

s32 F_080DD924(u16 a0);

u16 CardIdToNumber(u16 a0) {
    u16 key = a0;
    s32 low = 1;
    s32 high = card_total_number + 1;
    s32 prev_low = 1;
    s32 prev_high = high;
    s32 mid;
    u16 v;

    for (;;) {
        mid = (low + high) / 2;
        v = card_number_to_id[mid];
        if (v == key) {
            return (u16)mid;
        }
        if (low == high) {
            return 0;
        }
        if (v < key) {
            low = mid;
        }
        if (v > key) {
            high = mid;
        }
        if (prev_low == low && prev_high == high) {
            return 0;
        }
        prev_low = low;
        prev_high = high;
    }
}
