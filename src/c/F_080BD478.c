#include "global.h"
#include "structs/Unk1C8.h"
#include "structs/SysState.h"

void F_080BB8C0(u32 position, u32, u32);

#define LOW_BYTE(halfword) (*(u8 *)&(halfword))

void F_080BD478(void) {
    struct Unk1C8 *list = SysState.unk_1C8;

    if (list)
        F_080BB8C0((list->unk_10 >> 8 << 8 | LOW_BYTE(list->unk_10)) |
                       (list->unk_12 >> 8 << 8 | LOW_BYTE(list->unk_12)) << 16,
                   0, 0);
}
