#include "global.h"
#include "characters.h"
#include "character_pda_icons.inc"

s32 GetMapCharacterIcon(enum Character character) {
    switch (character) {
        PDA_ICON_CASES
        default:
            return 28;
    }
}
