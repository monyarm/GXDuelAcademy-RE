#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

/* identical to F_080B08FC (matched), with its names changed by decompdecomp */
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

s32 F_080D7DD0();
s32 F_080D843C(void);
s32 F_080B0234(s32 a);
s32 F_080B0744(s32 a);
s32 CallFunctionBxR0(s32 a);
void F_080E1C9C(void *dst, void *src, s32 size);
void FastClearMemory(void *dst, s32 size);

s32 F_080D8484(void) {
    u32 idx = SysState_.idx;

    if (idx == 0) {
        F_080D7DD0();
        SysState_.idx++;
        return 0;
    }
    return (u16)F_080D843C();
}

s32 F_080B0864(void);

void F_080B0998(s32 arg0, s32 arg1, s32 arg2, s32 arg3);

s32 F_080D843C(void);
