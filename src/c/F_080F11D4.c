#include "global.h"
#include "structs/SoundDriver.h"

extern u8 SoundDriver_[] asm("SoundDriver");
extern u8 UnkRam_03000D6C[];
extern s32 BiosDiv(s32, s32);

void F_080F11B4(s32 a0, u32 a1);

void F_080F11D4(s32 a0, u32 a1, u32 a2) {
    F_080F0F94(a0);
    SoundDriver_[0x387] = a2;
    SoundDriver_[0x388] = a1 & 3;
}

void F_080F1200(s32 a0);

u32 F_080F115C(s32 a0, s32 a1, s32 a2);
