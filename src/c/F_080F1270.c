#include "global.h"
#include "structs/SoundDriver.h"

extern u8 SoundDriver_[] asm("SoundDriver");
extern u8 UnkRam_03000E0C[];
extern u8 UnkRam_03000D6C[];

void F_080F12A4(u32 a0);

void F_080F1270(s32 a0, u32 a1, s32 a2, u32 a3) {
    StartSfx(a0);
    SoundDriver.unk_387 = a1;
    SoundDriver.unk_388 = a3 & 3;
    F_080F1200(a2);
}

void F_080F12F8(s32 a0, u32 a1);

s32 F_080F1338(void);
