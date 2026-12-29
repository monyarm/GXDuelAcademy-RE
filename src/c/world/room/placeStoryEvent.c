#include "global.h"
#include "event_ids.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "game/calendar.h"
#include "rooms.h"
#include "structs/DayState.h"
#include "structs/SaveData.h"

u16 GetFlag(Flag16 flag);

/* a character waits in the room with the event; shown: who is seen there */
#define WAIT_IN_ROOM(character_, shown)            \
    SaveData.characters[character_].room = room;   \
    DayState.character_events[character_] = event; \
    SaveData.rooms[room].event = event;            \
    SaveData.rooms[room].character = shown

/* puts the characters of a story event into a room when it is time for it; returns the event, or 0 */
u32 PlaceStoryEvent(u32 room) {
    s32 year, month, day;
    enum Event event = 0;
    enum Dorm dorm = SaveData.player.dorm;
    u32 rank = SaveData.player.rank;

    DaysToYearMonthDay(SaveData.today, &year, &month, &day);
    switch (room) {
        case ROOM_DUEL_ACADEMY_DUEL_ARENA:
            break;
        case ROOM_DUEL_ACADEMY_CLASSROOM:
            if (GetFlag(FLAG_KNOWS_BLAIRS_SECRET) == 1 && !GetFlag(FLAG_BASTION_SEVENTH_DECK_DONE) &&
                DayState.character_events[CHARACTER_BASTION] == 0) {
                event = EVENT_BASTION_SEVENTH_DECK;
                WAIT_IN_ROOM(CHARACTER_BASTION, CHARACTER_BASTION);
            }
            break;
        case ROOM_DUEL_ACADEMY_GYM:
            if (GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1 && SaveData.period == PERIOD_NIGHT &&
                GetFlag(FLAG_SHADOW_DUELIST_1) == 1 && GetFlag(FLAG_SHADOW_DUELIST_2) == 1 &&
                !GetFlag(FLAG_SHADOW_DUELIST_3) && DayState.character_events[CHARACTER_SHADOW_DUELIST] == 0) {
                event = EVENT_SHADOW_DUELIST_3;
                WAIT_IN_ROOM(CHARACTER_SHADOW_DUELIST, CHARACTER_EVERYONE);
            }
            break;
        case ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM:
            if (GetFlag(FLAG_SAW_HEROES_SCOLDED) == 1 && GetFlag(FLAG_BEAT_YUGIS_DECK) == 1 &&
                RANK_AT_LEAST(rank, RANK_SHREWD_DUELIST) && SaveData.period <= 1u &&
                !GetFlag(FLAG_KNOWS_BLAIRS_SECRET) && DayState.character_events[CHARACTER_BLAIR] == 0 &&
                DayState.character_events[CHARACTER_ZANE] == 0) {
                event = EVENT_BLAIRS_SECRET;
                SaveData.characters[CHARACTER_BLAIR].room = room;
                SaveData.characters[CHARACTER_ZANE].room = room;
                DayState.character_events[CHARACTER_BLAIR] = event;
                DayState.character_events[CHARACTER_ZANE] = event;
                SaveData.rooms[room].event = event;
                SaveData.rooms[room].character = CHARACTER_EVERYONE;
            }
            break;
        case ROOM_SLIFER_RED_DORM_YOUR_ROOM:
            if (dorm == DORM_SLIFER && SaveData.counters[COUNTER_DAYS_IN_MY_ROOM].running &&
                SaveData.counters[COUNTER_DAYS_IN_MY_ROOM].count > 8u &&
                DayState.character_events[CHARACTER_CHUMLEY] == 0) {
                event = EVENT_CHUMLEY_VISIT;
                WAIT_IN_ROOM(CHARACTER_CHUMLEY, CHARACTER_EVERYONE);
            }
            break;
        case ROOM_OCEAN_NEXT_TO_OCEAN:
            if (event == 0 && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1 && SaveData.period == PERIOD_NIGHT &&
                GetFlag(FLAG_SHADOW_DUELIST_1) == 1 && !GetFlag(FLAG_SHADOW_DUELIST_2) &&
                DayState.character_events[CHARACTER_SHADOW_DUELIST] == 0) {
                event = EVENT_SHADOW_DUELIST_2;
                WAIT_IN_ROOM(CHARACTER_SHADOW_DUELIST, CHARACTER_EVERYONE);
            }
            break;
        case ROOM_VOLCANO_NEAR_CRATER:
            if (event == 0 && GetFlag(FLAG_BEAT_OBELISK_QUEENS) == 1 && SaveData.period == PERIOD_NIGHT &&
                !GetFlag(FLAG_SHADOW_DUELIST_1) && DayState.character_events[CHARACTER_SHADOW_DUELIST] == 0) {
                event = EVENT_SHADOW_DUELIST_1;
                WAIT_IN_ROOM(CHARACTER_SHADOW_DUELIST, CHARACTER_EVERYONE);
            }
            break;
    }
    return event;
}
