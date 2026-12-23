#include "global.h"
#include "packs.h"

struct PackOffsets
{
    u32 name;
    u32 dorothy;
    u32 sadie;
};
extern const struct PackOffsets shop_string_offsets[];
extern const u8 shop_strings[];

const u8 *GetPackName(u16 a0) {
    if (a0 < PACK_COUNT) return shop_strings + shop_string_offsets[a0].name;
    return 0;
}
