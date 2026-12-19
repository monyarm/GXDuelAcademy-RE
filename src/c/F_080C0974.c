#include "global.h"
#include "structs/CardListScreen.h"

extern u8 BaseMemoryAddr[];

extern u8 CardListScreen_[] asm("CardListScreen");

s32 F_080E2634(s32 a0);

void F_080C195C(void);

void F_080E3D74(void *a0, void *a1, s32 a2, s32 a3);

void F_080B0FB4(void);

void F_080C0B00(s32 a0, s32 a1);

u8 *GetBanlistEntry(s32 a0);

s32 F_080C0974(void) {
    unsigned char new_var2;
    s32 ret;
    int new_var;
    new_var = 1;
    new_var2 = new_var;
    if (F_080E2634(((((u32)BaseMemoryAddr[0]) << 27) >> 30) + new_var2) == 0) {
        ret = 0;
    } else {
        F_080C195C();
        CardListScreen_[0x1818] |= new_var2;
        ret = new_var2;
    }
    return ret;
}

typedef union
{
    u8 b;
    struct
    {
        u8 f0:1;
        u8 f1:1;
        u8 f2:6;
    } f;
} U1822;

void F_080C0AA4(u16 a0);

typedef struct
{
    u8 f0:5;
    u8 f1:3;
} B1820;

void F_080C0CB4(void);
