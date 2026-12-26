#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

/* its background's, or 0 */
u32 GetDialogueMap(void) {
    u32 result = (u32)SysState.dialogue;

    if (result) result = BGCNT_MAP((&REG_BG0CNT)[((struct Dialogue *)result)->bg]);
    return result;
}
