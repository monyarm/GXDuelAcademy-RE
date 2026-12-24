#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

/* same code as RunDeckEditor */
typedef struct
{
    u8 pad[0x1F2];
    u16 b0:6;
    u16 idx:8;
    u16 b1:2;
} SysStateIdx_t;

extern SysStateIdx_t SysState_ asm("SysState");

s32 RunSideDeckEditorSteps(void);
s32 OpenUnusedTrunkList(s32 a);
s32 RunTrunkListSteps(s32 a);

s32 RunTrunkList(void) {
    u32 idx = SysState_.idx;

    if (idx == 0) {
        OpenUnusedTrunkList(0);
        SysState_.idx++;
        return 0;
    }
    return (u16)RunTrunkListSteps(idx);
}

s32 RunSideDeckEditorSteps(void);
