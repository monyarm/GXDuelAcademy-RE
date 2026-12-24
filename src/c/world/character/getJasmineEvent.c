#include "global.h"
#include "structs/SaveData.h"

u32 GetJasmineEvent(void) {
    u32 event = 0;

    if (SaveData.player.rank <= 2u) event = 230;
    return event;
}
