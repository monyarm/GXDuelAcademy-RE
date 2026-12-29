#include "global.h"
#include "structs/SaveData.h"
#include "characters.h"
#include "flags.h"
#include "game/calendar.h"
#include "game/plan.h"
#include "game/random.h"
#include "rooms.h"
#include "schedule.h"
#include "yearly_events.h"
#include "game/steps.h"
#include "structs/DayState.h"
#include "structs/SysState.h"

/* by the player's state, weekday or Saturday, period, and one of four at random */
extern const u8 npc_schedule_selector[4][2][3][4];
extern const u8 npc_schedules[]; /* a room per character */
u16 GetFlag(Flag16 flag);
u32 ChooseFirstDaysEvent(void);
u32 GetCurrentDayEvent(void);
Room32 GetPlayerRoom(void);
s32 CheckDayEvent(u32 day);
void ClearEventPlanned(u32 script);
u16 CheckMeetDay(u32 day);
u16 CheckDuelDay(u32 day);
u16 CheckAllowanceDay(u32 day);
u16 CheckShopDay(u32 day);
void CloseOtherRooms(u32 room);
u32 SetRoomAppointmentEvent(s32 character, s32 room);
void SetRoomEvent(enum Character character, Room32 room);
void UpdateHeadChecksum(void);
s32 RunShopVisit(void);
s32 AdvanceTime(void);
void ClearRoomCharacters(void);
void ClearRoomEvents(void);
void OpenRooms(void);
u32 PlaceStoryEvent(u32 room);
u32 GetEmptyRoomEvent(u32 room);

/* somebody waits in a room, and all others are closed */
#define WAIT_IN_ONLY_ROOM(room_, character_)        \
    SaveData.rooms[room_].character = character_;   \
    SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY; \
    CloseOtherRooms(room_);                         \
    SysState.rooms_set_up = 1

/* the principal goes home in the afternoon already, once the player is the King of Games */
#define CLOSE_AT_NIGHT(closed_, principal_gone)                          \
    SaveData.rooms[ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM].closed = closed_; \
    SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].closed = closed_;             \
    if (GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1)                         \
    SaveData.rooms[ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE].closed = principal_gone

/* the state of a player who fell back to the first dorm; the others are the enum Dorm */
#define SLIFER_AGAIN 3

/* its event, or who is in which room */
s32 SetUpPartOfDay(void) {
    s32 year, month, day;
    struct SaveDay shop;
    u32 found = 0;
    u32 cancelled = 0;
    u32 index, i;

    if (ChooseFirstDaysEvent()) {
        DayState.next_screen = RunRoom;
        return 1;
    }
    index = GetCurrentDayEvent();
    if (index != 0) {
        switch (SaveData.days[index].kind) {
            case SCHEDULE_EVENT:
            case SCHEDULE_EXAM:
                SysState.event = SaveData.days[index].event;
                if (SaveData.days[index].room == 0) SaveData.room = GetPlayerRoom();
                else SaveData.room = SaveData.days[index].room;
                DayState.next_screen = RunRoom;
                found = 1;
                cancelled = (u16)CheckDayEvent(index);
                SaveData.days[index].done = 1;
                ClearEventPlanned(SaveData.days[index].event);
                break;
            case SCHEDULE_MEET:
                cancelled = CheckMeetDay(index);
                if (cancelled == 0) {
                    u32 room = SaveData.days[index].room;
                    u32 character = SaveData.days[index].character;

                    if (SaveData.days[index].room == 0) room = GetPlayerRoom();
                    SaveData.rooms[room].event = SaveData.days[index].event;
                    WAIT_IN_ONLY_ROOM(room, character);
                }
                found = 1;
                break;
            case SCHEDULE_DUEL:
                cancelled = CheckDuelDay(index);
                if (cancelled == 0) {
                    u32 room = SaveData.days[index].room;
                    u32 character = SaveData.days[index].character;
                    u32 event = SetRoomAppointmentEvent(character, room);

                    WAIT_IN_ONLY_ROOM(room, character);
                    SaveData.days[index].event = event;
                    UpdateHeadChecksum();
                }
                found = 1;
                break;
            case SCHEDULE_ALLOWANCE:
                SysState.event = SaveData.days[index].event;
                SaveData.room = SaveData.days[index].room;
                DayState.next_screen = RunRoom;
                SaveData.days[index].done = 1;
                cancelled = CheckAllowanceDay(index);
                found = 1;
                break;
            case SCHEDULE_SHOP:
                SaveData.room = ROOM_DUEL_ACADEMY_SHOP;
                DayState.next_screen = RunShopVisit;
                SaveData.days[index].done = 1;
                cancelled = CheckShopDay(index);
                if (cancelled != 0) break;
                if (WEEKDAY(SaveData.today) == TUESDAY && SaveData.period == PERIOD_MORNING) {
                    u32 days = 7;

                    for (;;) {
                        DaysToYearMonthDay(SaveData.today + days, &year, &month, &day);
                        if (IS_YEARLY_EVENT_DATE(month, day) ||
                            FindSaveDay(SaveData.today + days, PERIOD_MORNING)) {
                            days += 7;
                            continue;
                        }
                        break;
                    }
                    shop.day = days + TODAY;
                    shop.period = PERIOD_MORNING;
                    shop.character = 0;
                    SET_HIDDEN_PLAN(shop, SCHEDULE_SHOP, ROOM_DUEL_ACADEMY_SHOP);
                    shop.event = 0;
                    AddSaveDay(&shop);
                }
                found = 1;
                break;
        }
    }
    if (cancelled == 1) {
        SysState.days_passed += AdvanceTime();
        SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
        SysState.step_1 = 0;
        RESET_STEPS_FROM_2();
        return 0;
    }
    if (found == 0 && SaveData.room == ROOM_DUEL_ACADEMY_DUEL_ACADEMY) {
        if (!SysState.rooms_set_up) {
            ClearRoomCharacters();
            ClearRoomEvents();
            OpenRooms();
            if (GetFlag(FLAG_DAY_OVER) == 1) SaveData.room = GetPlayerRoom();
            else {
                enum Dorm state = 0;
                u32 on_weekday, schedule;

                for (i = 0; i < CHARACTER_COUNT; i++) DayState.character_events[i] = 0;
                for (i = 1; i < ROOM_COUNT; i++) SaveData.rooms[i].event = PlaceStoryEvent(i);
                if (WEEKDAY(SaveData.today) == SATURDAY &&
                    (SaveData.period == PERIOD_MORNING || SaveData.period == PERIOD_AFTERNOON) &&
                    DayState.character_events[CHARACTER_SADIE] == 0 &&
                    SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].event == 0) {
                    SaveData.characters[CHARACTER_SADIE].room = ROOM_DUEL_ACADEMY_SHOP;
                    SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].character = CHARACTER_SADIE;
                    SetRoomEvent(CHARACTER_SADIE, ROOM_DUEL_ACADEMY_SHOP);
                }
                switch (SaveData.player.dorm) {
                    case DORM_SLIFER:
                        if (!GetFlag(FLAG_CHANGED_DORM)) state = DORM_SLIFER;
                        else state = SLIFER_AGAIN;
                        break;
                    case DORM_RA:
                        state = DORM_RA;
                        break;
                    case DORM_OBELISK:
                        state = DORM_OBELISK;
                        break;
                }
                on_weekday = WEEKDAY(SaveData.today) != SATURDAY;
                i = RANDOM(4);
                schedule = npc_schedule_selector[state][on_weekday][SaveData.period][i];
                for (i = 1; i < CHARACTER_COUNT; i++) {
                    if (DayState.character_events[i] == 0) {
                        u32 room = npc_schedules[schedule * CHARACTER_COUNT + i];

                        if (SaveData.rooms[room].event == 0) {
                            if (SaveData.characters[i].present) {
                                SaveData.characters[i].room = room;
                                SaveData.rooms[room].character = i;
                                SetRoomEvent(i, room);
                            } else SaveData.rooms[room].character = 0;
                        }
                    }
                }
                for (i = 1; i < ROOM_COUNT; i++)
                    if (SaveData.rooms[i].event == 0) SaveData.rooms[i].event = GetEmptyRoomEvent(i);
            }
            SysState.rooms_set_up = 1;
            UpdateHeadChecksum();
        }
        if (SaveData.period == PERIOD_NIGHT) {
            CLOSE_AT_NIGHT(1, 1);
        } else if (SaveData.period == PERIOD_AFTERNOON) {
            CLOSE_AT_NIGHT(0, 1);
        } else {
            CLOSE_AT_NIGHT(0, 0);
        }
    }
    return 1;
}
