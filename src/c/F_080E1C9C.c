#include "global.h"

typedef struct
{
    u32 w[2];
} Blk8;

void F_080E1C9C(Blk8 *dst, Blk8 *src, u32 size) {
    Blk8 *s = src;
    Blk8 *d = dst;
    size = (size + 7) >> 3;
    while (size != 0) {
        *d++ = *s++;
        size--;
    }
}
