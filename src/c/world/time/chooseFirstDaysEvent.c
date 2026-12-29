#include "global.h"
#include "event_ids.h"
#include "characters.h"
#include "flags.h"
#include "game/event.h"
#include "game/plan.h"
#include "rooms.h"
#include "schedule.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

/* the rooms that open with the assignment of the dorms, */
#define SCHOOL_ROOMS(X)             \
    X(DUEL_ACADEMY_FRONT_OF_SCHOOL) \
    X(DUEL_ACADEMY_DUEL_ARENA)      \
    X(DUEL_ACADEMY_TEST_ROOM)       \
    X(DUEL_ACADEMY_CLASSROOM)       \
    X(DUEL_ACADEMY_GYM)             \
    X(DUEL_ACADEMY_SHOP)            \
    X(DUEL_ACADEMY_DR_CROWLERS_ROOM)
/* and those that open with the first night, when the player has met the first characters */
#define OTHER_ROOMS(X)                       \
    X(OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM)  \
    X(OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM) \
    X(RA_YELLOW_DORM_FRONT_OF_DORM)          \
    X(SLIFER_RED_DORM_FRONT_OF_DORM)         \
    X(SLIFER_RED_DORM_CAFETERIA)             \
    X(SLIFER_RED_DORM_YOUR_ROOM)             \
    X(SLIFER_RED_DORM_HEADMASTERS_ROOM)      \
    X(SLIFER_RED_DORM_JADENS_ROOM)           \
    X(DUEL_ACADEMY_SHOP)                     \
    X(OCEAN_NEXT_TO_OCEAN)                   \
    X(VOLCANO_NEAR_CRATER)                   \
    X(HARBOR_HARBOR)
#define FIRST_CHARACTERS(X) \
    X(JADEN) X(SYRUS) X(CHUMLEY) X(ALEXIS) X(CROWLER) X(BANNER) X(DOROTHY) X(SADIE) X(PROCTOR)

#define OPEN_ROOM(name)   SaveData.rooms[ROOM_##name].open = 1;
#define SET_PRESENT(name) SaveData.characters[CHARACTER_##name].present = 1;
#define SET_MET(name)     SaveData.characters[CHARACTER_##name].met = 1;

/* 0 when all of them are over */
u32 ChooseFirstDaysEvent(void) {
    struct SaveDay plan;
    enum Event event = 0;

    if (!GetFlag(FLAG_GOT_DORM)) {
        if (!GetFlag(FLAG_HEARD_ENTRANCE_SPEECH)) {
            event = EVENT_ENTRANCE_CEREMONY;
            SaveData.room = ROOM_DUEL_ACADEMY_GYM;
        } else {
            event = EVENT_DORM_ASSIGNMENT;
            SaveData.room = ROOM_DUEL_ACADEMY_GYM;
            SCHOOL_ROOMS(OPEN_ROOM)
        }
    } else if (!GetFlag(FLAG_FIRST_NIGHT_DONE)) {
        event = EVENT_FIRST_NIGHT;
        SaveData.room = ROOM_SLIFER_RED_DORM_CAFETERIA;
        SaveData.period = PERIOD_NIGHT;
        OTHER_ROOMS(OPEN_ROOM)
        FIRST_CHARACTERS(SET_PRESENT)
        FIRST_CHARACTERS(SET_MET)
        plan.day = TODAY + 1;
        plan.period = PERIOD_MORNING;
        SET_HIDDEN_PLAN(plan, SCHEDULE_EVENT, ROOM_DUEL_ACADEMY_CLASSROOM);
        plan.character = CHARACTER_ALEXIS;
        plan.event = EVENT_FIRST_LESSON;
        AddSaveDay(&plan);
        plan.period = PERIOD_AFTERNOON;
        plan.room = ROOM_DUEL_ACADEMY_CLASSROOM;
        plan.character = CHARACTER_BANNER;
        plan.event = EVENT_FIRST_ALLOWANCE;
        AddSaveDay(&plan);
        plan.day = TODAY + 2;
        plan.period = PERIOD_MORNING;
        SET_HIDDEN_PLAN(plan, SCHEDULE_EVENT, ROOM_DUEL_ACADEMY_SHOP);
        plan.character = CHARACTER_JADEN;
        plan.event = EVENT_SHOP_INTRODUCTION;
        AddSaveDay(&plan);
    }
    if (event != 0) SysState.event = event;
    return event;
}
