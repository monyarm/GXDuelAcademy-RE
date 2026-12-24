#include "global.h"
#include "packs.h"
#include "structs/PackOpening.h"
#include "structs/ShopState.h"

u16 GetPackCardNumbers(s32 pack, u16 *numbers); /* s32: the original does not narrow i here */
u16 GetCollectedPercent(u16 count, const u16 *cards);

/* only for the packs in the basket */
void SetCollectedPercents(void) {
    u16 numbers[512];
    s32 i;

    for (i = 0; i < PACK_COUNT; i++)
        if (ShopState.basket[i] != 0)
            PackOpening.percent_collected[i] = GetCollectedPercent(GetPackCardNumbers(i, numbers), numbers);
}
