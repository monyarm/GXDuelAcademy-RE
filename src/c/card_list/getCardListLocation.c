#include "global.h"
#include "structs/CardListData.h"

struct O
{
    u8 pad[0x70BE];
    u16 count;
};

s32 GetCardListLocation(s32 a0) {
    u16 count = ((struct O *)&CardListData)->count;

    if (a0 < (s32)count) {
        u32 w = *(u32 *)((struct CardListEntry *)&CardListData + a0);
        return (w << 13) >> 24;
    }
    return 255;
}

asm(".hword 0x2000");
asm(".hword 0x4770");
asm(".hword 0x2000");
asm(".hword 0x4770");
