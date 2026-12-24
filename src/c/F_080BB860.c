#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

/* where its background's tiles are, or 0 */
u32 F_080BB860(void) {
    u32 result = (u32)SysState.dialogue;

    if (result) result = (((&REG_BG0CNT)[((struct Dialogue *)result)->bg] & 0xC) << 12) + 0x06000000;
    return result;
}
