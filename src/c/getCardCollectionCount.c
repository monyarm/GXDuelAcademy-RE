#include "global.h"

extern u16 card_total_number[];

void F_080E6EF8(void);

typedef struct {
    u8 pad[0x3848];
    u32 dp;
} BaseMem_t;

extern BaseMem_t BaseMemoryAddr;

u32 GetCardCollectionCount(s32 a0)
{
    u16 flag = a0;
    u32 total = 0;
    u16 nc = card_total_number[0];
    u32 n;
    u8 *p;

    if (nc != 0) {
        p = (u8 *)&BaseMemoryAddr;
        n = nc;
        do {
            s32 v = (u8)(*(u16 *)(p + 4) >> 3);
            if (flag == 0 && v > 0) {
                v = 1;
            }
            total += v;
            p += 0x0C;
        } while (--n != 0);
    }
    return total;
}
