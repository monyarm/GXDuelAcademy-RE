#include "global.h"
#include "character_pda_icons.inc"

s32 GetPdaIconSlot(u32 a0) {
    s32 v0;
    switch (a0 - 1) {
        PDA_ICON_SLOT_CASES
        default:
            v0 = 28;
    }
    return v0;
}
