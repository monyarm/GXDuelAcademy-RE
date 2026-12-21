// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

typedef struct
{
    u8 pad0[0x364];
    u16 f364;
    u8 pad1[0x374 - 0x366];
    u16 f374;
    u8 pad2[0x38A - 0x376];
    u8 f38A;
    u8 pad3[0x39C - 0x38B];
    u8 f39C;
} SoundDriver_t;

extern SoundDriver_t SoundDriver_ asm("SoundDriver");

void F_080F1D20(void) {
    SoundDriver_.f364 |= 5;
}
