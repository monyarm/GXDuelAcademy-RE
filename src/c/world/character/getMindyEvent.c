#include "global.h"
#include "structs/SaveData.h"

/* the event of talking to Mindy, 0 for none */
u32 GetMindyEvent(void) {
    u32 event = 0;

    if (SaveData.player.rank <= 2u) event = 235;
    return event;
}
