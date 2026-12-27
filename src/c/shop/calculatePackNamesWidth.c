#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "packs.h"
#include "structs/ShopState.h"

const void *GetPackName(u32 pack);

void CalculatePackNamesWidth(void) {
    u32 widest = 0;
    s32 i;

    TextState.large = 1;
    for (i = 0; i < PACK_COUNT; i++) {
        u16 width = GetTextWidth(GetPackName(i));
        if (widest < width) widest = width;
    }
    ShopState.pack_names_width = ((s32)(widest + 7) / 8) + 2;
}
