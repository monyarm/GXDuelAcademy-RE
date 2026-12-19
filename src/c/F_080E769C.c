#include "global.h"

/* same code as F_080E70B8 */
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

void F_080E769C(void) {
    u16 *p;
    u16 v;
    s32 n;

    FastClearMemory((void *)0x06000000, 0x800);
    p = (u16 *)0x06000140;
    v = 0x10;
    n = 0xBF;
    do {
        u16 t = v;
        v = t + 1;
        *p = t;
        p++;
        n--;
    } while (n >= 0);
    p = (u16 *)0x060000C0;
    v = 0xD0;
    n = 0x3F;
    do {
        u16 t = v;
        v = t + 1;
        *p = t;
        p++;
        n--;
    } while (n >= 0);
}

void UpdateSaveChecksum(void);

void UpdateHeadChecksum(void);

s32 IsSaveChecksumValid(void);
