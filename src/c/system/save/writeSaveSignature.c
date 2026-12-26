#include "global.h"
#include "strings/debug_strings.h"
#include "structs/SaveData.h"

void WriteSaveSignature(void) {
    const char *from = str_yugiohgx;
    u8 *to = SaveData.signature;
    s32 i;

    for (i = 0; i < (s32)sizeof SaveData.signature; i++) *to++ = *from++;
}
