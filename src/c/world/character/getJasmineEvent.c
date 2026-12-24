#include "global.h"
#include "structs/SaveData.h"

/* the event of talking to Jasmine, 0 for none */
u32 GetJasmineEvent(void) {
    u32 event = 0;

    if (SaveData.player.rank <= 2u) event = 230;
    return event;
}
