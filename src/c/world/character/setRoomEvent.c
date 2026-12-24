#include "global.h"
#include "game/character_event.h"
#include "structs/SaveData.h"

#define DECLARE(character, name) u32 Get##name##Event(u32 room);
#define CASE(character, name)           \
    case character:                     \
        event = Get##name##Event(room); \
        break;

EACH_CHARACTER(DECLARE)

void SetRoomEvent(s32 character, s32 room) {
    u32 event = 0;

    switch (character) { EACH_CHARACTER(CASE) }
    SaveData.rooms[room].event = event;
}
