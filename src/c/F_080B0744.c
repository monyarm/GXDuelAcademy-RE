#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

typedef struct {
    u8 pad[0xE188];
    u16 b0 : 3;
    u16 idx : 8;
    u16 b1 : 5;
} CardListDataIdx_t;

typedef struct {
    u8 pad[0x1E4];
    u32 field;
} SysStateT06F4;

typedef struct {
    u8 pad[0x1800];
    u32 field;
} CardListScreenT06F4;

extern CardListDataIdx_t CardListData_ asm("CardListData");
extern SysStateT06F4 SysState_ asm("SysState");
extern CardListScreenT06F4 CardListScreen_ asm("CardListScreen");
extern u8 BaseMemoryAddr[];
extern u32 __bss_end[];
extern u32 D_097EDDD8[];

s32 CallFunctionBxR0(s32 a);
void F_080B9598(void);
void F_080B986C(void);
s32 F_080E2634(s32 a);

s32 F_080B0744(void) {
    if (D_097EDDD8[CardListData_.idx] != 0) {
        if ((CallFunctionBxR0(D_097EDDD8[CardListData_.idx]) << 16) != 0) {
            CardListData_.idx++;
        }
        return 0;
    }
    return 1;
}

s32 F_080B06F4(void);

s32 F_080B056C(void);

s32 F_080B19D0(void);
