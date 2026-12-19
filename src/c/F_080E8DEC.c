#include "global.h"
#include "structs/ScreenWork.h"

extern u8 BaseMemoryAddr;

struct Off0
{
    u8 _pad0[8];
    u16 m8;
};
s32 F_080E8DEC(void) {
    F_080E84C0();
    if (F_080E2634(((u32)(BaseMemoryAddr << 27) >> 30) + 1) != 0) {
        if (((struct Off0 *)&ScreenWork)->m8 != 0) {
            F_080E6DAC(18);
        } else {
            F_080E6DAC(45);
        }
        return 1;
    } else {
        return 0;
    }
}
