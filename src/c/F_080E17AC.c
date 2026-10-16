#include "global.h"

extern u32 konami_code;

s32 F_080E17AC(void) {
    return (u16)F_080E1768(&konami_code, 10);
}
