// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

typedef struct {
    u8 pad0[0x364];
    u16 f364;
    u8 pad1[0x374 - 0x366];
    u16 f374;
    u8 pad2[0x39C - 0x376];
    u8 f39C;
} SoundDriver_t;

extern SoundDriver_t SoundDriver_ asm("SoundDriver");

void F_080F1CC4(u8 a0);

void F_080F1CD4(u16 a0);

void F_080F1CF0(void)
{
    SoundDriver_.f364 |= 4;
}

void F_080F1D08(void);
