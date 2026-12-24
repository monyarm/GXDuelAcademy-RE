#include "global.h"
#include "characters.h"
#include "flags.h"
#include "game/character_event.h"
#include "rooms.h"

u16 GetFlag(u32 flag);

/* the event of talking to Alexis */
u32 GetAlexisEvent(u32 room) {
    u32 event = 0;
    u32 rank = SaveData.player.rank;

    if (!SaveData.characters[CHARACTER_ALEXIS].met) event = 1;
    if (event == 0) {
        if (SaveData.week_day > 91 && SaveData.week_day % 7 == 6 && SaveData.period == 2 &&
            room == ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM && !GetFlag(FLAG_BEAT_OBELISK_QUEENS))
            event = 573;
        if (event == 0) {
            EVENT_BY_RANK(rank, 90, 96, 102);
        }
    }
    return event;
}
