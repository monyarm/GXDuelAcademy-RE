#include "global.h"

void F_080E6EF8(void);

extern u8 BaseMemoryAddr[];

typedef struct {
    u8 f0 : 1;
    u8 f1 : 1;
    u8 f2 : 1;
    u8 f3 : 1;
    u8 f4 : 1;
    u8 f5 : 1;
    u8 f6 : 1;
    u8 f7 : 1;
} BitsT;

s32 F_0809DD78(u16 *p) {
    u8 *b = BaseMemoryAddr;
    ((BitsT *)(b + p[0] * 12 + 0x4CEC))->f0 = 0;
    ((BitsT *)(b + p[0] * 12 + 0x4CEC))->f2 = 0;
    F_080E6EF8();
    return 1;
}
