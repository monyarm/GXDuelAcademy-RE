#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/RoomState.h"

extern char UnkRam_0203B610[];

const char *GetDormText(u16 dorm);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void StartMessage(const char *text, u32 size);
u32 RunMessage(void);
void SetPlayerDormFlags(u32 dorm);

/* moves the player to another dorm and says so */
s32 EventDormNotify(const u16 *args) {
    u16 dorm = args[0];
    s32 done = 0;
    char *text = UnkRam_0203B610;

    if (!RoomState.command_started) {
        ReplaceStringInTemplate2(text, str_your_dorm_is_now_5_s_7, GetDormText(dorm));
        StartMessage(text, 12);
        RoomState.command_started = 1;
    }
    if (RunMessage() == 5) {
        SetPlayerDormFlags(dorm);
        done = 1;
    }
    return done;
}
