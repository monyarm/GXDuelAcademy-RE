#include "global.h"
#include "structs/SysState.h"

/* Whether the last `count` entries of the key-state ring (SysState+0x154, write
   index in unk_152_10) equal `keys`, oldest first; at most 15. */
s32 F_080E1768(u16 *keys, s32 count)
{
    if (count > 15)
        return 0;
    for (; count != 0; keys++, count--) {
        if (((u16 *)SysState.unk_154)[(SysState.unk_152_10 - count + 16) & 15] != *keys)
            return 0;
    }
    return 1;
}
