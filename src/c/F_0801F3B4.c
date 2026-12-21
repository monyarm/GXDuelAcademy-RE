#include "global.h"

struct Unk19EE0
{
    u8 pad[0xC];
    u16 val;
};
extern struct Unk19EE0 UnkRam_02019EE0;

void F_0801F3B4(s32 arg0, s32 arg1) {
    if (arg0 != 0) {
        if ((s32)(s16)UnkRam_02019EE0.val - arg1 > -0x1F40) {
            UnkRam_02019EE0.val = UnkRam_02019EE0.val - arg1;
        } else {
            UnkRam_02019EE0.val = -0x1F40;
        }
    } else {
        if ((s32)(s16)UnkRam_02019EE0.val + arg1 <= 0x1F3F) {
            UnkRam_02019EE0.val = UnkRam_02019EE0.val + arg1;
        } else {
            UnkRam_02019EE0.val = 0x1F40;
        }
    }
}
