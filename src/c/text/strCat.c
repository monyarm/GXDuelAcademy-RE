#include "global.h"

u8 *StrCat(u8 *dst, u8 *src) {
    u8 *end;
    u8 *src_ptr;
    u8 *dst_ptr;
    for (end = dst; *end != 0; end = end + 1) {
    }
    src_ptr = src;
    dst_ptr = end;
    while (*src_ptr != 0) {
        *dst_ptr = *src_ptr;
        src_ptr = src_ptr + 1;
        dst_ptr = dst_ptr + 1;
    }
    *dst_ptr = 0;
    return dst_ptr;
}
