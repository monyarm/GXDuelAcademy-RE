#include "global.h"
#include "character_pda_icons.inc"

s32 F_080EB584(u32 a0) {
    switch (a0 - 1) {
        PDA_ICON_CASES
        default:
            return 28;
    }
}
