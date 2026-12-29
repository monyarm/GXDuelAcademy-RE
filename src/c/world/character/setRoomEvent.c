#include "global.h"
#include "game/character_event.h"
#include "structs/SaveData.h"

#define DECLARE(Name) u32 Get##Name##Event(u32 room);
#define CASE(Name)                      \
    case ENUM_NAME(CHARACTER_, Name):   \
        event = Get##Name##Event(room); \
        break;

EACH_CHARACTER(DECLARE)

void SetRoomEvent(enum Character character, Room32 room) {
    u32 event = 0;

    switch (character) { EACH_CHARACTER(CASE) }
    SaveData.rooms[room].event = event;
}
