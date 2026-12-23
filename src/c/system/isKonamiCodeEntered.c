#include "global.h"

extern const u16 konami_code[];

s32 IsKonamiCodeEntered(void) {
    return (u16)WereKeysPressed(konami_code, 10);
}
