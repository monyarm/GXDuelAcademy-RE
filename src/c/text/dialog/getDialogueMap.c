#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

/* its background's, or 0 */
u32 GetDialogueMap(void) {
    u32 result = (u32)SysState.dialogue;

    if (result) result = (((&REG_BG0CNT)[((struct Dialogue *)result)->bg] & 0x1F00) << 3) + 0x06000000;
    return result;
}
