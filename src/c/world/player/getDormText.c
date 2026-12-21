#include "global.h"

extern u8 *D_097F0D88[] asm("rank_titles + 0x38");

u8 *GetDormText(u32 idx) {
    if (idx <= 2) {
        return D_097F0D88[idx];
    }
    return NULL;
}
