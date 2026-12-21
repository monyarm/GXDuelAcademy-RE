#include "global.h"
#include "structs/CardListData.h"

u16 F_0800B858(void) {
    u8 *base = (u8 *)&CardListData;
    return *(u16 *)(base + 0x70BE);
}
