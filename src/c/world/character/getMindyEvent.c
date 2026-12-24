#include "global.h"
#include "event_ids.h"
#include "structs/SaveData.h"

u32 GetMindyEvent(void) {
    u32 event = 0;

    if (SaveData.player.rank <= 2u) event = EVENT_MINDY_DUEL_TOP;
    return event;
}
