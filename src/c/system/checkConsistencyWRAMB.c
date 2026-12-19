#include "global.h"

typedef struct
{
    u8 pad0[0x3856];
    u16 field_3856;
    u8 pad1[0x6184 - 0x3856 - 2];
    u16 field_6184;
} BaseMemoryT;

extern BaseMemoryT BaseMemoryAddr;

void FastClearMemory(void *dst, s32 size);
void F_080E1484(void);
s32 F_080E6E70(void);
s32 F_080E6E38(void);

void F_080E70B8(void);

void F_080E6F18(void);

void F_080E6EF8(void);

s32 CheckConsistencyWRAMB(void) {
    u16 v = (u16)F_080E6E70();
    u16 cur = BaseMemoryAddr.field_6184;
    s32 result = 0;

    if (v == cur) {
        result = 1;
    }
    return result;
}
