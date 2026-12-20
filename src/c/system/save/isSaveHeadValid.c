#include "global.h"
#include "strings/debug_strings.h"

extern u32 UnkRam_0200384E;

s32 IsSaveHeadValid(void) {
    if (StringIsDifferent(&str_yugiohgx, &UnkRam_0200384E, 8) == 0) {
        if (IsHeadChecksumValid() << 16 != 0) return 1;
    }
    return 0;
}
