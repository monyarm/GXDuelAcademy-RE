#include "global.h"
#include "structs/CardListData.h"
#include "structs/SysState.h"

typedef struct
{
    u8 pad[0x1F2];
    u16 b0:6;
    u16 idx:8;
    u16 b1:2;
} SysStateIdx_t;

extern SysStateIdx_t SysState_ asm("SysState");

s32 OpenSideDeckEditor();
s32 RunSideDeckEditorSteps(void);

s32 RunSideDeckEditor(void) {
    u32 idx = SysState_.idx;

    if (idx == 0) {
        OpenSideDeckEditor();
        SysState_.idx++;
        return 0;
    }
    return (u16)RunSideDeckEditorSteps();
}

s32 RunSideDeckEditorSteps(void);
