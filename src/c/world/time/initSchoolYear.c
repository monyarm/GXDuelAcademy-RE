#include "global.h"
#include "structs/SaveData.h"
#include "characters.h"
#include "counters.h"
#include "game/plan.h"
#include "rooms.h"
#include "schedule.h"

s32 PlanFixedEvents(void);
void UpdateHeadChecksum(void);

#define START_COUNTER(id, count_, daily_) \
    SaveData.counters[id].count = count_; \
    SaveData.counters[id].running = 1;    \
    SaveData.counters[id].daily = daily_

/* clears what a school year changes and plans its fixed events */
void InitSchoolYear(void) {
    struct SaveDay shop;
    struct SavePlayer *player = &SaveData.player;
    struct SaveCharacter *character = SaveData.characters;
    struct SaveDay *day = SaveData.days;
    u32 i;

    for (i = 0; i < 32; i++) player->name[i] = 0;
    player->dorm = DORM_SLIFER;
    player->rank = 12; /* the lowest */
    player->normal_spells_used = 0;
    player->normal_traps_used = 0;
    player->duel_feats = 0;
    for (i = 0; i < 36; i++) {
        character->present = 0;
        character->mail_unlocked = 0;
        character->met = 0;
        character->room = 0;
        character->unk_2 = 0xFFFF;
        character->wins = 0;
        character->losses = 0;
        character->ties = 0;
        character->unk_A = 0;
        character++;
    }
    for (i = 0; i < 26; i++) {
        SaveData.rooms[i].open = 0;
        SaveData.rooms[i].unk_0_1 = 0;
        SaveData.rooms[i].character = 0;
    }
    for (i = 0; i < 384; i++) {
        day->day = 0;
        day->period = 3; /* none */
        day->character = CHARACTER_BASTION;
        day->room = ROOM_CURRENT_ROOM;
        day->unk_3_4 = 0;
        day->unk_3_7 = 0;
        day->kind = 0;
        day->unk_4_4 = 0;
        day->unk_6_0 = 0;
        day->script = 0;
        day++;
    }
    SaveData.unk_5B04 = 0;
    SaveData.unk_5B06 = 0;
    SaveData.days[0].day = 0xFFFF; /* not used; sorts before all */
    for (i = 0; i < 12; i++) SaveData.flags[i] = 0;
    for (i = 0; i < 201; i++) {
        SaveData.unk_5B20[i].open = 0;
        SaveData.unk_5B20[i].won = 0;
        SaveData.unk_5B20[i].unk_0_2 = 0;
    }
    for (i = 0; i < 40; i++) {
        SaveData.counters[i].running = 0;
        SaveData.counters[i].daily = 0;
        SaveData.counters[i].keep = 0;
        SaveData.counters[i].count = 0;
    }
    SaveData.counters[COUNTER_EXAM_YEAR].count = 0;
    SaveData.counters[COUNTER_EXAM_MONTH].count = 10;
    SaveData.counters[COUNTER_ALLOWANCE_YEAR].count = 0;
    SaveData.counters[COUNTER_ALLOWANCE_MONTH].count = 11;
    SaveData.counters[COUNTER_OCTOBER_DAY_YEAR].count = 1;
    START_COUNTER(COUNTER_DAYS_IN_SLIFER, 0, 0);
    START_COUNTER(COUNTER_PROWLER_RUMOR, 90, 1);
    START_COUNTER(COUNTER_NEXT_SMALL_TALK, 15, 1);
    PlanFixedEvents();
    shop.day = TODAY + 9;
    shop.period = PERIOD_MORNING;
    shop.character = 0;
    shop.room = ROOM_DUEL_ACADEMY_SHOP;
    shop.unk_3_4 = 7;
    shop.kind = SCHEDULE_SHOP;
    shop.unk_4_4 = 0;
    shop.unk_6_0 = 1;
    shop.script = 0;
    AddSaveDay(&shop);
    UpdateHeadChecksum();
}
