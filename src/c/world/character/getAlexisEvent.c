#include "global.h"
#include "game/calendar.h"
#include "characters.h"
#include "flags.h"
#include "game/character_event.h"
#include "rooms.h"

u16 GetFlag(u32 flag);

u32 GetAlexisEvent(u32 room) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;

    if (!SaveData.characters[CHARACTER_ALEXIS].met) event = 1;
    if (event == 0) {
        if (SaveData.today > 91 && WEEKDAY(SaveData.today) == SATURDAY && SaveData.period == 2 &&
            room == ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM && !GetFlag(FLAG_BEAT_OBELISK_QUEENS))
            event = EVENT_OBELISK_QUEENS;
        if (event == 0) {
            EVENT_BY_RANK(rank, EVENT_ALEXIS_DUEL);
        }
    }
    return event;
}
