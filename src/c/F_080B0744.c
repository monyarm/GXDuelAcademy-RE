#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"
#include "structs/SysState.h"

typedef struct
{
    u8 pad[0xE188];
    u16 b0:3;
    u16 idx:8;
    u16 b1:5;
} CardListDataIdx_t;

extern CardListDataIdx_t CardListData_ asm("CardListData");
extern u32 D_097EDDD8[];

s32 CallFunctionBxR0(s32 a);

s32 F_080B0744(void) {
    if (D_097EDDD8[CardListData_.idx] != 0) {
        if ((CallFunctionBxR0(D_097EDDD8[CardListData_.idx]) << 16) != 0) {
            CardListData_.idx++;
        }
        return 0;
    }
    return 1;
}
