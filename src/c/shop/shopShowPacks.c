#include "global.h"
#include "structs/TextState.h"
#include "packs.h"

struct ShopStrings
{
    u32 unk_0;
    u32 name;
    u32 description;
};
extern const struct ShopStrings shop_string_offsets[]; /* into shop_strings, by enum Pack */
extern const char shop_strings[];

const char *ShopShowPacks(u16 pack, u16 description) {
    if (pack < PACK_COUNT) {
        if (description == 0) return shop_strings + shop_string_offsets[pack].name;
        return shop_strings + shop_string_offsets[pack].description;
    }
    return NULL;
}
