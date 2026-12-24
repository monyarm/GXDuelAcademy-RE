#include "global.h"
#include "flags.h"
#include "structs/SaveData.h"

u16 GetFlag(u32 flag);

/* the event of talking to Sheppard */
u32 GetSheppardEvent(void) {
    u32 event = 0;

    if (GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1) {
        if (!GetFlag(FLAG_BEAT_SHEPPARD)) event = 1005;
        else event = 1215;
    }
    if (event == 0) event = 938;
    return event;
}
