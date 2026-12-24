// compiler: agbcc
#include "global.h"
#include "structs/TextState.h"

void WriteSram(const void *src, void *dst, u32 size);
u32 VerifySram(const void *src, const void *dst, u32 size); /* 0 if equal */

/* the AGB library's WriteSramEx: up to three tries */
u32 WriteSramEx(const void *src, void *dst, u32 size) {
    u8 i;
    u32 result;

    for (i = 0; i < 3; i++) {
        WriteSram(src, dst, size);
        result = VerifySram(src, dst, size);
        if (result == 0) break;
    }
    return result;
}
