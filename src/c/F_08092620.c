#include "global.h"
#include "structs/DuelFieldState.h"

extern u8 BaseMemoryAddr;
extern u32 UnkRam_020281F8;

struct Off0
{
    u8 _pad0[4];
    u16 m4;
};
s32 F_08092620(void) {
    s32 v0;
    s32 v1;
    switch (*(u8 *)&UnkRam_020281F8) {
        case 0:
            F_08092210();
            v0 = ((u8 *)&UnkRam_020281F8)[2];
            ((u8 *)&UnkRam_020281F8)[2] = v0 + 1;
            if ((u8)(v0 + 1) > (s32)__divsi3(32, ((u32)(BaseMemoryAddr << 27) >> 30) + 1))
                *(u8 *)&UnkRam_020281F8 = *(u8 *)&UnkRam_020281F8 + 1;
            return 0;
        case 1:
            F_08092210();
            v1 = ((u8 *)&UnkRam_020281F8)[1];
            if (v1 != 0) {
                ((u8 *)&UnkRam_020281F8)[1] = v1 - 1;
                if (v1 - 1 << 24 == 0) {
                    *(u8 *)&UnkRam_020281F8 = *(u8 *)&UnkRam_020281F8 + 1;
                    ((struct Off0 *)&DuelFieldState)->m4 = 65503 & ((struct Off0 *)&DuelFieldState)->m4;
                }
            } else {
                *(u8 *)&UnkRam_020281F8 = *(u8 *)&UnkRam_020281F8 + 1;
                ((struct Off0 *)&DuelFieldState)->m4 = 65503 & ((struct Off0 *)&DuelFieldState)->m4;
            }
            return 0;
        default:
            return 1;
    }
}
