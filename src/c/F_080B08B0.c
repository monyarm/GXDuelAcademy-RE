#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

/* same code as F_080B0864 */
typedef struct
{
    u8 pad[0x1F2];
    u16 b0:6;
    u16 idx:8;
    u16 b1:2;
} SysStateIdx_t;

typedef struct
{
    u8 pad[0xE188];
    u16 b0:3;
    u16 idx:8;
    u16 b1:5;
} CardListDataIdx_t;

extern SysStateIdx_t SysState_ asm("SysState");
extern CardListDataIdx_t CardListData_ asm("CardListData");
extern u32 D_097EDE00[];

s32 F_080B0804(void);
s32 F_080B0314(s32 a);
s32 F_080B07A4(s32 a);

s32 F_080B08B0(void) {
    u32 idx = SysState_.idx;

    if (idx == 0) {
        F_080B0314(0);
        SysState_.idx++;
        return 0;
    }
    return (u16)F_080B07A4(idx);
}

s32 F_080B0804(void);
