#include "global.h"
#include "counters.h"
#include "flags.h"
#include "rooms.h"
#include "schedule.h"
#include "structs/EventWork.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "game/clamp.h"
#include "game/plan.h"
#include "game/room.h"

extern const u8 room_menu_options[][5];
u16 GetFlag(enum Flag flag);
void ResetEventCommand(void);
void FadeOutMusic(void);
u32 AdvanceTime(void);
void AddToCounter(enum Counter counter, u32 count);

u16 RunRoomMenuOption(void) {
    switch (room_menu_options[RoomState.menu][EventWork.result - 1]) {
        case ROOM_OPTION_USE_PDA:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_PDA);
            break;
        case ROOM_OPTION_TUTORIAL:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_PUZZLE_MENU);
            break;
        case ROOM_OPTION_SLEEP:
            if (GetFlag(FLAG_HOME_FOR_THE_NIGHT) == 1) {
                Period32 period = SaveData.period + 1;
                u32 warning = 0;

                for (; period <= PERIOD_NIGHT; period++) {
                    u32 day = FindSaveDay(SaveData.today, period);

                    if (day != 0) {
                        if (SaveData.days[day].kind == SCHEDULE_DUEL) {
                            RoomState.message = MESSAGE_PLANS_TODAY;
                            warning = MAX(warning, 2);
                        } else if (SaveData.days[day].kind == SCHEDULE_EVENT) {
                            RoomState.message = MESSAGE_TOO_NERVOUS;
                            warning = MAX(warning, 1);
                        } else if (SaveData.days[day].kind == SCHEDULE_MEET) {
                            RoomState.message = MESSAGE_TOO_NERVOUS;
                            warning = MAX(warning, 1);
                        }
                    }
                }
                if (warning != 0) {
                    ResetEventCommand();
                    NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_END_VISIT);
                    break;
                }
            }
            FadeOutMusic();
            while (SaveData.period <= 1u) {
                AdvanceTime();
                if (SaveData.player.dorm == DORM_SLIFER) {
                    SaveData.counters[COUNTER_DAYS_IN_MY_ROOM].running = 1;
                    AddToCounter(COUNTER_DAYS_IN_MY_ROOM, 1);
                }
            }
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_WEEKEND);
            break;
        case ROOM_OPTION_TIMED_DUEL:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_TIMED_DUELS);
            break;
        case ROOM_OPTION_CANCEL:
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_END_DAY);
            break;
    }
    return 1;
}
