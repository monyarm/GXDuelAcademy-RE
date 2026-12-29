#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/RoomState.h"
#include "game/message.h"

extern char MessageText[];

const char *GetDormText(u16 dorm);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void SetPlayerDormFlags(Dorm32 dorm);

s32 EventDormNotify(const u16 *args) {
    u16 dorm = args[0];
    s32 done = 0;
    char *text = MessageText;

    if (!RoomState.command_started) {
        ReplaceStringInTemplate2(text, str_your_dorm_is_now_5_s_7, GetDormText(dorm));
        StartMessage(text, 12);
        RoomState.command_started = 1;
    }
    if (RunMessage() == MESSAGE_CLOSED) {
        SetPlayerDormFlags(dorm);
        done = 1;
    }
    return done;
}
