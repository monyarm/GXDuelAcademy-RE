#include "global.h"
#include "character_pda_icons.inc"

s32 GetPdaIconSlot(u32 character) {
    s32 v0;
    switch (character - 1) {
        PDA_ICON_SLOT_CASES
        default:
            v0 = 28;
    }
    return v0;
}
