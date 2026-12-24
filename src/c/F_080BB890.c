#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

/* where its background's map is, or 0 */
u32 F_080BB890(void) {
    u32 result = (u32)SysState.dialogue;

    if (result) result = (((&REG_BG0CNT)[((struct Dialogue *)result)->bg] & 0x1F00) << 3) + 0x06000000;
    return result;
}
