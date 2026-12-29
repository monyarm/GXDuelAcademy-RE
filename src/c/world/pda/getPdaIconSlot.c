#include "global.h"
#include "characters.h"
#include "character_pda_icons.inc"

s32 GetPdaIconSlot(enum Character character) {
    s32 slot;
    switch (character) {
        PDA_ICON_SLOT_CASES
        default:
            slot = 28;
    }
    return slot;
}
