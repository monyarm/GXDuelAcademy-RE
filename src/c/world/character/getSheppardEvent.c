#include "global.h"
#include "event_ids.h"
#include "flags.h"
#include "structs/SaveData.h"

u16 GetFlag(u32 flag);

u32 GetSheppardEvent(void) {
    u32 event = 0;

    if (GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1) {
        if (!GetFlag(FLAG_BEAT_SHEPPARD)) event = EVENT_SHEPPARD_DUEL;
        else event = EVENT_SHEPPARD_NAME_CHANGE;
    }
    if (event == 0) event = EVENT_SHEPPARD_SMALL_TALK;
    return event;
}
