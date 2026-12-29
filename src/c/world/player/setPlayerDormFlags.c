#include "global.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
#include "rooms.h"
#include "structs/SaveData.h"

u16 GetFlag(enum Flag flag);
void SetFlag(enum Flag flag);
void SetCounter(enum Counter counter, u32 count, u16 daily, u16 keep);
void UpdateHeadChecksum(void);

#define OPEN_ROOM(room)  (SaveData.rooms[room].open = 1)
#define CLOSE_ROOM(room) (SaveData.rooms[room].open = 0)
#define DAYS_IN_SLIFER   SaveData.counters[COUNTER_DAYS_IN_SLIFER]

void SetPlayerDormFlags(Dorm32 dorm) {
    switch (dorm) {
        case DORM_OBELISK:
            if (!GetFlag(FLAG_MOVED_TO_OBELISK)) {
                SaveData.characters[CHARACTER_DAMON].present = 1;
                SaveData.characters[CHARACTER_TORREY].present = 1;
                SetFlag(FLAG_MOVED_TO_OBELISK);
            }
            OPEN_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM);
            OPEN_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
            OPEN_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
            CLOSE_ROOM(ROOM_SLIFER_RED_DORM_CAFETERIA);
            CLOSE_ROOM(ROOM_SLIFER_RED_DORM_YOUR_ROOM);
            CLOSE_ROOM(ROOM_RA_YELLOW_DORM_CAFETERIA);
            CLOSE_ROOM(ROOM_RA_YELLOW_DORM_YOUR_ROOM);
            DAYS_IN_SLIFER.count = 0;
            DAYS_IN_SLIFER.running = 0;
            break;
        case DORM_RA:
            if (!GetFlag(FLAG_MOVED_TO_RA)) {
                SaveData.characters[CHARACTER_BRIER].present = 1;
                SaveData.characters[CHARACTER_BEAUREGARD].present = 1;
                SaveData.characters[CHARACTER_DIMITRI].present = 1;
                SetCounter(COUNTER_DAYS_SINCE_RA, 30, 1, 1);
                if (!SaveData.characters[CHARACTER_SARTYR].present && SaveData.today > 61)
                    SaveData.characters[CHARACTER_SARTYR].present = 1;
                SetFlag(FLAG_MOVED_TO_RA);
            }
            OPEN_ROOM(ROOM_RA_YELLOW_DORM_FRONT_OF_DORM);
            OPEN_ROOM(ROOM_RA_YELLOW_DORM_CAFETERIA);
            OPEN_ROOM(ROOM_RA_YELLOW_DORM_YOUR_ROOM);
            SaveData.rooms[ROOM_RA_YELLOW_DORM_FRONT_OF_DORM].closed = 0;
            SaveData.rooms[ROOM_RA_YELLOW_DORM_CAFETERIA].closed = 0;
            SaveData.rooms[ROOM_RA_YELLOW_DORM_YOUR_ROOM].closed = 0;
            CLOSE_ROOM(ROOM_SLIFER_RED_DORM_CAFETERIA);
            CLOSE_ROOM(ROOM_SLIFER_RED_DORM_YOUR_ROOM);
            CLOSE_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
            CLOSE_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
            DAYS_IN_SLIFER.count = 0;
            DAYS_IN_SLIFER.running = 0;
            break;
        case DORM_SLIFER:
            if (SaveData.player.dorm != DORM_SLIFER) {
                DAYS_IN_SLIFER.count = 0;
                DAYS_IN_SLIFER.running = 1;
                DAYS_IN_SLIFER.daily = 0;
                if (!GetFlag(FLAG_CHANGED_DORM)) SetFlag(FLAG_CHANGED_DORM);
            }
            OPEN_ROOM(ROOM_SLIFER_RED_DORM_FRONT_OF_DORM);
            OPEN_ROOM(ROOM_SLIFER_RED_DORM_CAFETERIA);
            OPEN_ROOM(ROOM_SLIFER_RED_DORM_YOUR_ROOM);
            CLOSE_ROOM(ROOM_RA_YELLOW_DORM_CAFETERIA);
            CLOSE_ROOM(ROOM_RA_YELLOW_DORM_YOUR_ROOM);
            CLOSE_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_LOBBY);
            CLOSE_ROOM(ROOM_OBELISK_BLUE_BOYS_DORM_YOUR_ROOM);
            break;
    }
    SaveData.player.dorm = dorm;
    UpdateHeadChecksum();
}
