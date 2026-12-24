#include "global.h"

/* 0 (the list alone) to 4 (the popup alone) */
void SetPopupBlend(s32 level) {
    u16 weight = level * 4;

    REG_BLDCNT = 0x3F40;
    REG_BLDALPHA = (u8)weight | (u8)(16 - weight) << 8;
}
