#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

typedef struct {
    u8 pad[0xE188];
    u16 b0 : 3;
    u16 idx : 8;
    u16 b1 : 5;
} CardListDataIdx_t;
extern CardListDataIdx_t CardListData_ asm("CardListData");

struct SST {
    u8 pad[0x1F4];
    u16 lo6 : 6;
    u16 idx : 8;
    u16 hi2 : 2;
    u16 hi16 : 16;
};
extern struct SST SysState_ asm("SysState");

extern u32 D_097F0BB4[];

s32 CallFunctionBxR0(s32 a);

s32 F_080BB568(void) {
    if (D_097F0BB4[CardListData_.idx] != 0) {
        if ((CallFunctionBxR0(D_097F0BB4[CardListData_.idx]) << 16) != 0) {
            CardListData_.idx++;
        }
        return 0;
    }
    return 1;
}

s32 F_080BB5C8(void);

s32 PopFormatStack(u32 *arg0, u16 *arg1);

s32 F_080BCB70(void);
