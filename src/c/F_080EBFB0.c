#include "global.h"

#include "global.h"

typedef struct {
    u8 pad00[0xC];
    u16 unkC;
} DObject;

extern DObject *UnkRam_03002F70[];

void F_080EBFB0(u16 a) {
    DObject **base = UnkRam_03002F70;
    DObject **p = base;
    do {
        if (a != 0) {
            (*p)->unkC &= 0xFCFF;
            F_080EBE9C();
        } else {
            (*p)->unkC |= 0x200;
        }
    } while (++p <= base + 3);
}
