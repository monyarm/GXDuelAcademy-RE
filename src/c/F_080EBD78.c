#include "global.h"

typedef struct {
    u8 pad00[0xC];
    u16 unkC;
} DObject;

typedef struct {
    DObject *head;
    u32 pad04[2];
    DObject *slots[4];
} DTable;

extern DTable UnkRam_03002ED0;

void F_080EBD78(u16 a) {
    u32 i;
    DObject **p;
    if (a != 0) {
        UnkRam_03002ED0.head->unkC &= 0xFCFF;
    } else {
        UnkRam_03002ED0.head->unkC |= 0x200;
        i = 0;
        p = &UnkRam_03002ED0.slots[0];
        do {
            (*p)->unkC |= 0x200;
            p++;
            i++;
        } while (i <= 3);
    }
}
