#include "global.h"

extern const u16 konami_code[];

s32 IsKonamiCodeEntered(void) {
    return (u16)F_080E1768(konami_code, 10);
}
