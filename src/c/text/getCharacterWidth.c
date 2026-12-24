#include "global.h"
#include "structs/TextState.h"

struct Off0
{
    u8 _pad0[8];
    u8 m8;
};
s32 GetCharacterWidth(void) {
    return ((u32)(((struct Off0 *)&TextState)->m8 << 30) >> 31) + 5;
}
