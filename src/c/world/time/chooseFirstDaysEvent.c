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

/* 0 when all of them are over */
u32 ChooseFirstDaysEvent(void) {
    struct SaveDay plan;
    u32 event = 0;

    if (!GetFlag(FLAG_GOT_DORM)) {
        if (!GetFlag(FLAG_HEARD_ENTRANCE_SPEECH)) {
            event = EVENT_ENTRANCE_CEREMONY;
            SaveData.room = ROOM_DUEL_ACADEMY_GYM;
        } else {
            event = EVENT_DORM_ASSIGNMENT;
            SaveData.room = ROOM_DUEL_ACADEMY_GYM;
            SaveData.rooms[ROOM_DUEL_ACADEMY_FRONT_OF_SCHOOL].open = 1;
            SaveData.rooms[ROOM_DUEL_ACADEMY_DUEL_ARENA].open = 1;
            SaveData.rooms[ROOM_DUEL_ACADEMY_TEST_ROOM].open = 1;
            SaveData.rooms[ROOM_DUEL_ACADEMY_CLASSROOM].open = 1;
            SaveData.rooms[ROOM_DUEL_ACADEMY_GYM].open = 1;
            SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].open = 1;
            SaveData.rooms[ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM].open = 1;
        }
    } else if (!GetFlag(FLAG_FIRST_NIGHT_DONE)) {
        event = EVENT_FIRST_NIGHT;
        SaveData.room = ROOM_SLIFER_RED_DORM_CAFETERIA;
        SaveData.period = PERIOD_NIGHT;
        SaveData.rooms[ROOM_OBELISK_BLUE_BOYS_DORM_FRONT_OF_DORM].open = 1;
        SaveData.rooms[ROOM_OBELISK_BLUE_GIRLS_DORM_FRONT_OF_DORM].open = 1;
        SaveData.rooms[ROOM_RA_YELLOW_DORM_FRONT_OF_DORM].open = 1;
        SaveData.rooms[ROOM_SLIFER_RED_DORM_FRONT_OF_DORM].open = 1;
        SaveData.rooms[ROOM_SLIFER_RED_DORM_CAFETERIA].open = 1;
        SaveData.rooms[ROOM_SLIFER_RED_DORM_YOUR_ROOM].open = 1;
        SaveData.rooms[ROOM_SLIFER_RED_DORM_HEADMASTERS_ROOM].open = 1;
        SaveData.rooms[ROOM_SLIFER_RED_DORM_JADENS_ROOM].open = 1;
        SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].open = 1;
        SaveData.rooms[ROOM_OCEAN_NEXT_TO_OCEAN].open = 1;
        SaveData.rooms[ROOM_VOLCANO_NEAR_CRATER].open = 1;
        SaveData.rooms[ROOM_HARBOR_HARBOR].open = 1;
        SaveData.characters[CHARACTER_JADEN].present = 1;
        SaveData.characters[CHARACTER_SYRUS].present = 1;
        SaveData.characters[CHARACTER_CHUMLEY].present = 1;
        SaveData.characters[CHARACTER_ALEXIS].present = 1;
        SaveData.characters[CHARACTER_CROWLER].present = 1;
        SaveData.characters[CHARACTER_BANNER].present = 1;
        SaveData.characters[CHARACTER_DOROTHY].present = 1;
        SaveData.characters[CHARACTER_SADIE].present = 1;
        SaveData.characters[CHARACTER_PROCTOR].present = 1;
        SaveData.characters[CHARACTER_JADEN].met = 1;
        SaveData.characters[CHARACTER_SYRUS].met = 1;
        SaveData.characters[CHARACTER_CHUMLEY].met = 1;
        SaveData.characters[CHARACTER_ALEXIS].met = 1;
        SaveData.characters[CHARACTER_CROWLER].met = 1;
        SaveData.characters[CHARACTER_BANNER].met = 1;
        SaveData.characters[CHARACTER_DOROTHY].met = 1;
        SaveData.characters[CHARACTER_SADIE].met = 1;
        SaveData.characters[CHARACTER_PROCTOR].met = 1;
        plan.day = TODAY + 1;
        plan.period = PERIOD_MORNING;
        plan.room = ROOM_DUEL_ACADEMY_CLASSROOM;
        plan.unk_3_4 = 7;
        plan.kind = SCHEDULE_EVENT;
        plan.unk_4_4 = 0;
        plan.unk_6_0 = 1;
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
        plan.room = ROOM_DUEL_ACADEMY_SHOP;
        plan.unk_3_4 = 7;
        plan.kind = SCHEDULE_EVENT;
        plan.unk_4_4 = 0;
        plan.unk_6_0 = 1;
        plan.character = CHARACTER_JADEN;
        plan.event = EVENT_SHOP_INTRODUCTION;
        AddSaveDay(&plan);
    }
    if (event != 0) SysState.event = event;
    return event;
}
