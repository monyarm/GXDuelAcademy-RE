#include "global.h"
#include "rooms.h"
#include "structs/SaveData.h"

/* the event of talking to Sadie, 0 for none */
u32 GetSadieEvent(u32 room) {
    u32 event = 0;

    if (room == ROOM_DUEL_ACADEMY_SHOP) event = 300;
    return event;
}
