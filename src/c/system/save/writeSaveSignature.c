#include "global.h"
#include "strings/debug_strings.h"

extern u8 UnkRam_0200384E[];

void WriteSaveSignature(void) {
    u8 *s = str_yugiohgx;
    u8 *d = UnkRam_0200384E;
    s32 i = 7;
    do {
        *d++ = *s++;
    } while (--i >= 0);
}
