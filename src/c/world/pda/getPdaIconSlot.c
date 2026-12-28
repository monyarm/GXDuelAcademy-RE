#include "global.h"
#include "character_pda_icons.inc"

s32 GetPdaIconSlot(u32 character) {
    s32 slot;
    switch (character - 1) {
        PDA_ICON_SLOT_CASES
        default:
            slot = 28;
    }
    return slot;
}
