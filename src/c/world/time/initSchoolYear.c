#include "global.h"
#include "structs/SaveData.h"
#include "characters.h"
#include "counters.h"
#include "flags.h"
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

    for (i = 0; i < ARRAY_SIZE(player->name); i++) player->name[i] = 0;
    player->dorm = DORM_SLIFER;
    player->rank = RANK_APPRENTICE_DUELIST; /* the lowest */
    player->normal_spells_used = 0;
    player->normal_traps_used = 0;
    player->duel_feats = 0;
    for (i = 0; i < CHARACTER_COUNT; i++) {
        character->present = 0;
        character->mail_unlocked = 0;
        character->met = 0;
        character->room = 0;
        character->unused_2 = 0xFFFF;
        character->wins = 0;
        character->losses = 0;
        character->ties = 0;
        character->unused_A = 0;
        character++;
    }
    for (i = 0; i < ROOM_COUNT; i++) {
        SaveData.rooms[i].open = 0;
        SaveData.rooms[i].closed = 0;
        SaveData.rooms[i].character = 0;
    }
    for (i = 0; i < DAYS_COUNT; i++) {
        day->day = 0;
        day->period = PERIOD_NONE; /* none */
        day->character = CHARACTER_BASTION;
        day->room = ROOM_CURRENT_ROOM;
        day->busy = 0;
        day->done = 0;
        day->kind = 0;
        day->unused_4_4 = 0;
        day->hidden = 0;
        day->event = 0;
        day++;
    }
    SaveData.day_count = 0;
    SaveData.exam_topic = 0;
    SaveData.days[0].day = 0xFFFF; /* not used; sorts before all */
    for (i = 0; i < ARRAY_SIZE(SaveData.flags); i++) SaveData.flags[i] = 0;
    for (i = 0; i < EXAM_QUESTION_COUNT; i++) {
        SaveData.exam_questions[i].asked = 0;
        SaveData.exam_questions[i].right = 0;
        SaveData.exam_questions[i].picked = 0;
    }
    for (i = 0; i < COUNTER_COUNT; i++) {
        SaveData.counters[i].running = 0;
        SaveData.counters[i].daily = 0;
        SaveData.counters[i].keep = 0;
        SaveData.counters[i].count = 0;
    }
    SaveData.counters[COUNTER_EXAM_YEAR].count = 0;
    SaveData.counters[COUNTER_EXAM_MONTH].count = 10;
    SaveData.counters[COUNTER_ALLOWANCE_YEAR].count = 0;
    SaveData.counters[COUNTER_ALLOWANCE_MONTH].count = 11;
    SaveData.counters[COUNTER_CARD_LIMITS_YEAR].count = 1;
    START_COUNTER(COUNTER_DAYS_IN_SLIFER, 0, 0);
    START_COUNTER(COUNTER_PROWLER_RUMOR, 90, 1);
    START_COUNTER(COUNTER_NEXT_SMALL_TALK, 15, 1);
    PlanFixedEvents();
    shop.day = TODAY + 9;
    shop.period = PERIOD_MORNING;
    shop.character = 0;
    SET_HIDDEN_PLAN(shop, SCHEDULE_SHOP, ROOM_DUEL_ACADEMY_SHOP);
    shop.event = 0;
    AddSaveDay(&shop);
    UpdateHeadChecksum();
}
