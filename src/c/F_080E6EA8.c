#include "global.h"

typedef struct {
    u8 pad0[0x3856];
    u16 field_3856;
} BaseMemoryT;
extern BaseMemoryT BaseMemoryAddr;
s32 F_080E6E38(void);

s32 F_080E6EA8(void) {
    u16 v = (u16)F_080E6E38();
    u16 cur = BaseMemoryAddr.field_3856;
    s32 result = 0;

    if (v == cur) {
        result = 1;
    }
    return result;
}
