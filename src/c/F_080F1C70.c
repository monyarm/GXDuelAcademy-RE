#include "global.h"
#include "structs/SoundDriver.h"

extern u32 UnkRam_03001054;
extern u16 sound_rate_scale[];

struct Elem0
{
    s32 field_0;
    u8 _pad0[4];
    u8 field_8;
    u8 field_9;
    u8 _pad1[7];
    u8 field_17;
    u8 _pad2[2];
};
void F_080F1C70(s32 a0, s32 a1, s32 a2) {
    if (((struct Elem0 *)&UnkRam_03001054)[a0].field_0 == 0) {
        ((struct Elem0 *)&UnkRam_03001054)[a0].field_9 = 127;
        ((struct Elem0 *)&UnkRam_03001054)[a0].field_17 = 127;
        return;
    } else {
        if (a2 != 0) {
            ((struct Elem0 *)&UnkRam_03001054)[a0].field_17 = a1;
            ((struct Elem0 *)&UnkRam_03001054)[a0].field_9 = a1;
        }
        ((struct Elem0 *)&UnkRam_03001054)[a0].field_8 =
            sound_rate_scale[SoundDriver.unk_38A] * a1 >> 12 << 1;
    }
}
