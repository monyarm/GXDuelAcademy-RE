#include "global.h"
#include "event_ids.h"
#include "flags.h"
#include "game/room.h"
#include "game/save.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u32 FadeOut(u32 speed);
u32 FadeIn(u32 speed);
s32 IsSongFadeDone(void);
void StopMusic(void);
u32 GetCardLimitsEveEvent(void);
void LoadRoomBackground(u32 room, u32 period);
void DrawPeriodIcon(void);
u32 SendMailOfEvent(s32 event);
void SetFlag(enum Flag flag);
const u16 *GetEventScript(u32 script);

s32 LeaveRoomForWeekend(void) {
    s32 done = 0;

    switch (SysState.step_2) {
        case 0:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1) == 1) SysState.step_2++;
            break;
        case 1:
            if (IsSongFadeDone()) {
                StopMusic();
                SysState.step_2++;
            }
            break;
        case 2: {
            enum Event event = GetCardLimitsEveEvent();

            if (event != 0) {
                LoadRoomBackground(SaveData.room, SaveData.period);
                RoomState.reload_background = 0;
                DrawPeriodIcon();
                if (event != EVENT_CARD_LIMITS_EVE) SysState.event = event;
                if (SendMailOfEvent(event) == 1) {
                    if (event == EVENT_CARD_LIMITS_EVE) {
                        SetFlag(FLAG_MAP_EVENT_PENDING);
                        SysState.room_visited = 3;
                    } else {
                        SysState.room_visited = 2;
                    }
                    RoomState.wait_frames = 60;
                    SysState.step_2++;
                } else {
                    RoomState.script = GetEventScript(event);
                    NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_START_AGAIN);
                    done = 1;
                }
            } else {
                NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_ADVANCE_TIME);
                done = 1;
            }
            break;
        }
        case 3:
            RoomState.wait_frames--;
            if (RoomState.wait_frames <= 0) SysState.step_2++;
            break;
        case 4:
            if (FadeIn(8)) {
                NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_YOU_HAVE_MAIL);
                done = 1;
            }
            break;
        default:
            SysState.step_2++;
            done = 1;
            break;
    }
    return done;
}
