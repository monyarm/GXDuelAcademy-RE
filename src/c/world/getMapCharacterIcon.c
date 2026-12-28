#include "global.h"
#include "character_pda_icons.inc"

s32 GetMapCharacterIcon(u32 character) {
    switch (character - 1) {
        PDA_ICON_CASES
        default:
            return 28;
    }
}
