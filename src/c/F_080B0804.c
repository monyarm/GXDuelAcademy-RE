#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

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

s32 F_080B0488(s32 a);
s32 F_080B0804(void);
s32 F_080B0234(s32 a);
void F_080B0744(s32 a);
s32 CallFunctionBxR0(s32 a);
void F_080E1C9C(void *dst, void *src, s32 size);
void FastClearMemory(void *dst, s32 size);

s32 F_080B08FC(void);

s32 F_080B0864(void);

void F_080B0998(s32 arg0, s32 arg1, s32 arg2, s32 arg3);

s32 F_080B0804(void) {
    if (D_097EDE00[CardListData_.idx] != 0) {
        if ((CallFunctionBxR0(D_097EDE00[CardListData_.idx]) << 16) != 0) {
            CardListData_.idx++;
        }
        return 0;
    }
    return 1;
}
