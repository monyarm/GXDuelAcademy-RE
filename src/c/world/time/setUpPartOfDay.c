#include "global.h"
#include "structs/SaveData.h"
#include "characters.h"
#include "flags.h"
#include "game/calendar.h"
#include "game/plan.h"
#include "game/random.h"
#include "rooms.h"
#include "schedule.h"
#include "structs/DayState.h"
#include "structs/SysState.h"

/* by the player's state, weekday or Saturday, period, and one of four at random */
extern const u8 npc_schedule_selector[4][2][3][4];
extern const u8 npc_schedules[]; /* a room per character */
u16 GetFlag(u16 flag);
u32 ChooseFirstDaysEvent(void);
u32 GetCurrentDayEvent(void);
u32 GetPlayerRoom(void);
s32 CheckDayEvent(u32 day);
void ClearEventPlanned(u32 script);
u16 CheckMeetDay(u32 day);
u16 CheckDateDay(u32 day);
u16 CheckClassDay(u32 day);
u16 CheckShopDay(u32 day);
void CloseOtherRooms(u32 room);
u32 SetRoomAppointmentEvent(s32 character, s32 room);
void SetRoomEvent(s32 character, s32 room);
void UpdateHeadChecksum(void);
s32 RunShopVisit(void);
s32 AdvanceTime(void);
void ClearRoomCharacters(void);
void ClearRoomEvents(void);
void OpenRooms(void);
u32 PlaceStoryEvent(u32 room);
u32 GetEmptyRoomEvent(u32 room);

/* sets up the current part of the day: its event, or who is in which room */
s32 SetUpPartOfDay(void) {
    s32 year, month, day;
    struct SaveDay shop;
    u32 found = 0;
    u32 starts = 0;
    u32 index, i;

    if (ChooseFirstDaysEvent()) {
        DayState.next_screen = RunRoom;
        return 1;
    }
    index = GetCurrentDayEvent();
    if (index != 0) {
        switch (SaveData.days[index].kind) {
            case SCHEDULE_EVENT:
            case SCHEDULE_EVENT_ALT:
                SysState.event = SaveData.days[index].script;
                if (SaveData.days[index].room == 0) SaveData.room = GetPlayerRoom();
                else SaveData.room = SaveData.days[index].room;
                DayState.next_screen = RunRoom;
                found = 1;
                starts = (u16)CheckDayEvent(index);
                SaveData.days[index].done = 1;
                ClearEventPlanned(SaveData.days[index].script);
                break;
            case SCHEDULE_MEET:
                starts = CheckMeetDay(index);
                if (starts == 0) {
                    u32 room = SaveData.days[index].room;
                    u32 character = SaveData.days[index].character;

                    if (SaveData.days[index].room == 0) room = GetPlayerRoom();
                    SaveData.rooms[room].event = SaveData.days[index].script;
                    SaveData.rooms[room].character = character;
                    SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
                    CloseOtherRooms(room);
                    SysState.rooms_set_up = 1;
                }
                found = 1;
                break;
            case SCHEDULE_DATE:
                starts = CheckDateDay(index);
                if (starts == 0) {
                    u32 room = SaveData.days[index].room;
                    u32 character = SaveData.days[index].character;
                    u32 event = SetRoomAppointmentEvent(character, room);

                    SaveData.rooms[room].character = character;
                    SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
                    CloseOtherRooms(room);
                    SysState.rooms_set_up = 1;
                    SaveData.days[index].script = event;
                    UpdateHeadChecksum();
                }
                found = 1;
                break;
            case SCHEDULE_CLASS:
                SysState.event = SaveData.days[index].script;
                SaveData.room = SaveData.days[index].room;
                DayState.next_screen = RunRoom;
                SaveData.days[index].done = 1;
                starts = CheckClassDay(index);
                found = 1;
                break;
            case SCHEDULE_SHOP:
                SaveData.room = ROOM_DUEL_ACADEMY_SHOP;
                DayState.next_screen = RunShopVisit;
                SaveData.days[index].done = 1;
                starts = CheckShopDay(index);
                if (starts != 0) break;
                if (SaveData.week_day % 7 == 2 && SaveData.period == PERIOD_MORNING) {
                    u32 days = 7;

                    for (;;) {
                        DaysToYearMonthDay(SaveData.week_day + days, &year, &month, &day);
                        if ((month == 12 && day == 25) || (month == 1 && day == 1) ||
                            (month == 2 && day == 14) || (month == 3 && day == 14) ||
                            FindSaveDay(SaveData.week_day + days, 0)) {
                            days += 7;
                            continue;
                        }
                        break;
                    }
                    shop.day = days + TODAY;
                    shop.period = PERIOD_MORNING;
                    shop.character = 0;
                    shop.room = ROOM_DUEL_ACADEMY_SHOP;
                    shop.unk_3_4 = 7;
                    shop.kind = SCHEDULE_SHOP;
                    shop.unk_4_4 = 0;
                    shop.unk_6_0 = 1;
                    shop.script = 0;
                    AddSaveDay(&shop);
                }
                found = 1;
                break;
        }
    }
    if (starts == 1) {
        SysState.days_passed += AdvanceTime();
        SaveData.room = ROOM_DUEL_ACADEMY_DUEL_ACADEMY;
        SysState.step_1 = 0;
        SysState.step_2 = 0;
        SysState.step_3 = 0;
        SysState.step_4 = 0;
        return 0;
    }
    if (found == 0 && SaveData.room == ROOM_DUEL_ACADEMY_DUEL_ACADEMY) {
        if (!SysState.rooms_set_up) {
            ClearRoomCharacters();
            ClearRoomEvents();
            OpenRooms();
            if (GetFlag(FLAG_DAY_OVER) == 1) SaveData.room = GetPlayerRoom();
            else {
                u32 state = 0;
                u32 on_weekday, schedule;

                for (i = 0; i < 36; i++) DayState.character_events[i] = 0;
                for (i = 1; i < 26; i++) SaveData.rooms[i].event = PlaceStoryEvent(i);
                if (SaveData.week_day % 7 == 6 &&
                    (SaveData.period == PERIOD_MORNING || SaveData.period == PERIOD_AFTERNOON) &&
                    DayState.character_events[CHARACTER_SADIE] == 0 &&
                    SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].event == 0) {
                    SaveData.characters[CHARACTER_SADIE].room = ROOM_DUEL_ACADEMY_SHOP;
                    SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].character = CHARACTER_SADIE;
                    SetRoomEvent(CHARACTER_SADIE, ROOM_DUEL_ACADEMY_SHOP);
                }
                switch (SaveData.player.dorm) {
                    case DORM_SLIFER:
                        if (!GetFlag(FLAG_CHANGED_DORM)) state = 0;
                        else state = 3;
                        break;
                    case DORM_RA:
                        state = 1;
                        break;
                    case DORM_OBELISK:
                        state = 2;
                        break;
                }
                on_weekday = SaveData.week_day % 7 != 6;
                i = Mod(Random() & 0xFFFF, 4);
                schedule = npc_schedule_selector[state][on_weekday][SaveData.period][i];
                for (i = 1; i < 36; i++) {
                    if (DayState.character_events[i] == 0) {
                        u32 room = npc_schedules[schedule * 36 + i];

                        if (SaveData.rooms[room].event == 0) {
                            if (SaveData.characters[i].present) {
                                SaveData.characters[i].room = room;
                                SaveData.rooms[room].character = i;
                                SetRoomEvent(i, room);
                            } else SaveData.rooms[room].character = 0;
                        }
                    }
                }
                for (i = 1; i < 26; i++)
                    if (SaveData.rooms[i].event == 0) SaveData.rooms[i].event = GetEmptyRoomEvent(i);
            }
            SysState.rooms_set_up = 1;
            UpdateHeadChecksum();
        }
        if (SaveData.period == PERIOD_NIGHT) {
            SaveData.rooms[ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM].closed = 1;
            SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].closed = 1;
            if (GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1)
                SaveData.rooms[ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE].closed = 1;
        } else if (SaveData.period == PERIOD_AFTERNOON) {
            SaveData.rooms[ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM].closed = 0;
            SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].closed = 0;
            if (GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1)
                SaveData.rooms[ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE].closed = 1;
        } else {
            SaveData.rooms[ROOM_DUEL_ACADEMY_DR_CROWLERS_ROOM].closed = 0;
            SaveData.rooms[ROOM_DUEL_ACADEMY_SHOP].closed = 0;
            if (GetFlag(FLAG_BECAME_KING_OF_GAMES) == 1)
                SaveData.rooms[ROOM_DUEL_ACADEMY_PRINCIPALS_OFFICE].closed = 0;
        }
    }
    return 1;
}
