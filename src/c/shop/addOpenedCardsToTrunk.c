#include "global.h"
#include "structs/ShopState.h"

extern u8 PackOpening[];
extern void AddCopiesToTrunk(u32, u32);
extern void UpdateHeadChecksum(void);

void AddOpenedCardsToTrunk(void) {
    s32 i = 0;
    u8 *base = PackOpening;
    if (i < (s32) * (u16 *)(base + 0x1734)) {
        u16 *count = (u16 *)(base + 0x1734);
        u8 *p = base;
        do {
            AddCopiesToTrunk((u32)(*(u32 *)p << 10) >> 19, *(u16 *)(p + 2) >> 6);
            p += 4;
            i++;
        } while (i < (s32)*count);
    }
    UpdateHeadChecksum();
}
