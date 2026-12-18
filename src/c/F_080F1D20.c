// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

typedef struct {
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

typedef struct {
    u32 f00;
    u32 f04;
    u8 f08;
    u8 f09;
    u8 pad0A[2];
    u32 f0C;
    u8 pad10;
    u8 f11;
    u8 pad12[2];
} Unk54_t;

extern Unk54_t UnkRam_03001054[];
extern u16 sound_rate_tune[];
extern u16 sound_rate_scale[];

void F_080F26AC(void *a0, u32 a1, s32 a2);

void F_080F1D20(void)
{
    SoundDriver_.f364 |= 5;
}

s32 F_080F1D38(s32 a0);

void F_080F1C70(s32 a0, s32 a1, s32 a2);

void F_080F1C14(s32 a0, s32 a1, s32 a2);
