#include "global.h"
#include "packs.h"
#include "structs/PackTexts.h"

const char *GetPackName(u16 pack) {
    if (pack < PACK_COUNT) return shop_strings + shop_string_offsets[pack].name;
    return NULL;
}
