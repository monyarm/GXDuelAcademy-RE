#include "global.h"

u16 F_080E2634(u32);
u16 F_080E271C(u32);

extern struct
{
    u8 unk_0_0:4;
    u8 unk_0_4:4;
    u8 unk_1[4];
} UnkRam_0202B4D0;

s32 F_080843B8(void) {
    switch (UnkRam_0202B4D0.unk_0_0) {
        case 0:
            break;
        case 1:
            return F_080E2634(1);
        case 2:
            return F_080E271C(1);
    }
    return 1;
}
