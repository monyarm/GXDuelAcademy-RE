#include "global.h"
#include "structs/SysState.h"

/* Whether the last `count` entries of the key-state ring (SysState+0x154, write
   index in unk_152_10) equal `keys`, oldest first; at most 15. */
s32 WereKeysPressed(u16 *keys, s32 count) {
    if (count > 15) return 0;
    for (; count != 0; keys++, count--) {
        if (SysState.key_log[(SysState.key_log_next - count + 16) & 15] != *keys) return 0;
    }
    return 1;
}
