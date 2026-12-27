#include "global.h"
#include "structs/SaveData.h"

extern u8 *rank_titles[];

u8 *LoadDuelistFullName(u32 idx);

u8 *GetRankTitle(u32 idx) {
    if (idx - 1 <= RANK_DROPOUT_BOY - 1) {
        return rank_titles[idx];
    }
    return rank_titles[RANK_DROPOUT_BOY];
}

u8 *GetDormText(u32 idx);

u8 *LoadPlaceName(u32 idx);
