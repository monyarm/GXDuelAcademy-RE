#include "global.h"

typedef struct
{
    u8 pad0[0x3856];
    u16 field_3856;
    u8 pad1[0x6184 - 0x3856 - 2];
    u16 field_6184;
} SaveDataT;

extern SaveDataT SaveData;

void FastClearMemory(void *dst, s32 size);
void WriteSaveSignature(void);
s32 ComputeSaveChecksum(void);
s32 ComputeHeadChecksum(void);

void F_080E70B8(void);

void UpdateSaveChecksum(void);

void UpdateHeadChecksum(void);

s32 IsSaveChecksumValid(void) {
    u16 v = (u16)ComputeSaveChecksum();
    u16 cur = SaveData.field_6184;
    s32 result = 0;

    if (v == cur) {
        result = 1;
    }
    return result;
}
