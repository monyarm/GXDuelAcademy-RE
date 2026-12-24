#include "global.h"
#include "event_ids.h"
#include "rooms.h"
#include "structs/SaveData.h"

u32 GetSadieEvent(u32 room) {
    u32 event = 0;

    if (room == ROOM_DUEL_ACADEMY_SHOP) event = EVENT_SADIE_IN_SHOP;
    return event;
}
