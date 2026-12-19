#include "global.h"

extern u32 BaseMemoryAddr;
extern u32 F_0809FCA0;
extern u32 F_0809FD74;
extern u32 F_080EED00;
extern u32 UnkRam_03001800;

extern u16 BaseMemoryAddr__u16[] asm("BaseMemoryAddr");
s32 F_080CCE44(void) {
    if (UnkRam_03001800 != 0) {
        F_080E17E0(UnkRam_03001800);
    } else {
        if (FIELD(BaseMemoryAddr__u16[7206], 0, 12) == 0) {
            F_080E17E0((u32)&F_080EED00 + 1);
        } else {
            if ((u16)GetFlag(2) == 1) {
                F_080E17E0((u32)&F_0809FD74 + 1);
            } else {
                F_080E17E0((u32)&F_0809FCA0 + 1);
            }
        }
    }
    return 0;
}
