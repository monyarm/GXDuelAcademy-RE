#include "global.h"
#include "structs/TextState.h"
#include "packs.h"
#include "structs/PackTexts.h"

/* what the shopkeeper says about it */
const char *GetPackRecommendation(u16 pack, u16 sadie) {
    if (pack < PACK_COUNT) {
        if (!sadie) return shop_strings + shop_string_offsets[pack].dorothys_line;
        return shop_strings + shop_string_offsets[pack].sadies_line;
    }
    return NULL;
}
