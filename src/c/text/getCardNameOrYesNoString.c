#include "global.h"
#include "structs/SaveData.h"
#include "game/text.h"
#include "strings/system_string.h"

u16 CardIdToNumber(u16 id);

/* the name of a card by its id, or "Yes" for 0 and "No" for 1 */
const char *GetCardNameOrYesNoString(u32 id) {
    switch (id) {
        case 0:
            return str_yes;
        case 1:
            return str_no;
    }
#ifdef REGION_JP
    if (SAVE_JAPANESE_NAMES)
#else
    if (IS_JAPANESE_ROM() && SAVE_JAPANESE_NAMES)
#endif
        return card_names_jp + card_name_offsets_jp[CardIdToNumber(id)];
    return card_names + card_name_offsets_lookup[CardIdToNumber(id)];
}
