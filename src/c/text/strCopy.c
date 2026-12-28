#include "global.h"

u8 *StrCopy(u8 *dst, u8 *src) {
    u8 *src_ptr;
    u8 *dst_ptr;
    src_ptr = src;
    dst_ptr = dst;
    while (*src_ptr != 0) {
        *dst_ptr = *src_ptr;
        src_ptr = src_ptr + 1;
        dst_ptr = dst_ptr + 1;
    }
    *dst_ptr = 0;
    return dst_ptr;
}
