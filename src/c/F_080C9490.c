#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

/* same code as RunSideDeckEditor */
typedef struct
{
    u8 pad[0x1F2];
    u16 b0:6;
    u16 idx:8;
    u16 b1:2;
} SysStateIdx_t;

extern SysStateIdx_t SysState_ asm("SysState");

s32 InitTimedDuelSelect();
s32 RunTimedDuelSelect(void);

s32 F_080C9490(void) {
    u32 idx = SysState_.idx;

    if (idx == 0) {
        InitTimedDuelSelect();
        SysState_.idx++;
        return 0;
    }
    return (u16)RunTimedDuelSelect();
}

s32 RunTimedDuelSelect(void);
