#include "global.h"
#include "structs/Dialogue.h"
#include "structs/SysState.h"

/* its background's, or 0 */
u32 GetDialogueTiles(void) {
    u32 result = (u32)SysState.dialogue;

    if (result) result = BGCNT_TILES((&REG_BG0CNT)[((struct Dialogue *)result)->bg]);
    return result;
}
