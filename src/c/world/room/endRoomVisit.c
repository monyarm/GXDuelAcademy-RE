#include "global.h"
#include "game/room.h"
#include "game/calendar.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

u16 RunEventCommand(u32 opcode, const u16 *args);
void ResetRoomWindows2(void);
void F_0809E2D8(void);
void FadeOutMusic(void);

/* the end of a room's visit: what comes next is a duel, the weekend's screen or the map */
s32 EndRoomVisit(void) {
    u16 args[2];

    args[0] = RoomState.unk_146;
    args[1] = 0;
    if (RunEventCommand(5, args) == 1) {
        ResetRoomWindows2();
        if (RoomState.mail_event) {
            SysState.mail_waiting = 1;
            SysState.mail = RoomState.new_mail.mail;
            SysState.mail_character = RoomState.new_mail.character;
            SysState.mail_room = RoomState.new_mail.room;
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_YOU_HAVE_MAIL);
        } else if (WEEKDAY(SaveData.today) == FRIDAY) {
            FadeOutMusic();
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_WEEKEND);
        } else {
            NEXT_NIGHT_ROOM_STEP(NIGHT_ROOM_SHOW_MENU);
        }
        return 1;
    }
    F_0809E2D8();
    return 0;
}
