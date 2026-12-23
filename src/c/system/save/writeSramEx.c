// compiler: agbcc
#include "global.h"
#include "structs/TextState.h"

void F_080F22C4(const void *src, void *dst, u32 size);      /* write */
u32 F_080F2334(const void *src, const void *dst, u32 size); /* compare: 0 if equal */

/* the AGB library's WriteSramEx: up to three tries */
u32 WriteSramEx(const void *src, void *dst, u32 size) {
    u8 i;
    u32 result;

    for (i = 0; i < 3; i++) {
        F_080F22C4(src, dst, size);
        result = F_080F2334(src, dst, size);
        if (result == 0) break;
    }
    return result;
}
