#include "global.h"

extern u8 UnkRam_02004CC8;
extern u8 *D_097F0BC8[];
extern u8 *rank_titles[];
extern u8 *D_097F0D88[];
extern u8 *D_097F0CE8[];

u8 *LoadDuelistFullName(u32 idx);

u8 *GetRankTitle(u32 idx) {
    if (idx - 1 <= 0xC) {
        return rank_titles[idx];
    }
    return rank_titles[13];
}

u8 *GetDormText(u32 idx);

u8 *LoadPlaceName(u32 idx);
