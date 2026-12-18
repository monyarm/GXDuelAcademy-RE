#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

/* identical to F_080B0864 (matched), with its names changed by decompdecomp */
typedef struct {
    u8 pad[0x1F2];
    u16 b0 : 6;
    u16 idx : 8;
    u16 b1 : 2;
} SysStateIdx_t;

typedef struct {
    u8 pad[0xE188];
    u16 b0 : 3;
    u16 idx : 8;
    u16 b1 : 5;
} CardListDataIdx_t;

extern SysStateIdx_t SysState_ asm("SysState");
extern CardListDataIdx_t CardListData_ asm("CardListData");
extern u32 D_097EDE00[];

s32 F_080B0488();
s32 F_080B0804(void);
s32 F_080B0314(s32 a);
s32 F_080B07A4(s32 a);
s32 CallFunctionBxR0(s32 a);
void F_080E1C9C(void *dst, void *src, s32 size);
void FastClearMemory(void *dst, s32 size);

s32 F_080B08FC(void);

s32 F_080B08B0(void) {
    u32 idx = SysState_.idx;

    if (idx == 0) {
        F_080B0314(0);
        SysState_.idx++;
        return 0;
    }
    return (u16)F_080B07A4(idx);
}

void F_080B0998(s32 arg0, s32 arg1, s32 arg2, s32 arg3);

s32 F_080B0804(void);
