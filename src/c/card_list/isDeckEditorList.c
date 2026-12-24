#include "global.h"
#include "structs/CardListParams.h"

struct Off0
{
    u8 _pad0[8];
    u16 m8;
};
s32 IsDeckEditorList(void) {
    if (((struct Off0 *)&CardListParams)->m8 == 128 << 5) {
        return 1;
    } else {
        return 0;
    }
}
