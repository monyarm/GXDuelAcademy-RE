#include "global.h"

extern struct
{
    u8 unk_0[0x33F];
    u8 unk_33F;
    u8 unk_340[4];
    u8 unk_344;
} UnkRam_03000270;

void F_080DDA44(void) {
    if (UnkRam_03000270.unk_33F && UnkRam_03000270.unk_344) {
        u32 data;
        vu16 *sio = &REG_SIOCNT;

        data = 0xFEFE;
        sio[1] = data;
        sio[0] |= 0x80;
        REG_TM3CNT_H = 0xC0;
    }
}
