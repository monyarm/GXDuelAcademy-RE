#include "global.h"
#include "structs/SaveData.h"

u16 IsPackForSale(u16 pack);

s32 IsPackInStock(u16 pack) {
    if (IsPackForSale(pack) && SaveData.packs[pack].stock) return 1;
    return 0;
}
