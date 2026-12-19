#include "global.h"

typedef struct
{
    u8 pad0[0x3856];
    u16 field_3856;
} SaveDataT;
extern SaveDataT SaveData;
s32 ComputeHeadChecksum(void);

s32 IsHeadChecksumValid(void) {
    u16 v = (u16)ComputeHeadChecksum();
    u16 cur = SaveData.field_3856;
    s32 result = 0;

    if (v == cur) {
        result = 1;
    }
    return result;
}
