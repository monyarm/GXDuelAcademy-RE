#include "global.h"
#include "game/text.h"

const char *GetCardNameFromOrdId(u32 card) {
    if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES) return card_names_jp + card_name_offsets_jp[card];
    return card_names + card_name_offsets_lookup[card];
}
