#include "global.h"

extern u8 SaveData;

s32 F_0800DB20(void) {
    F_0809B9AC();
    return (u16)F_080E25BC(((u32)(SaveData << 27) >> 30) + 1);
}
