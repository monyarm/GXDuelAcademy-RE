#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/RoomState.h"

extern char UnkRam_0203B610[];

const char *GetRankTitle(u16 rank);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void StartMessage(const char *text, u32 size);
u32 RunMessage(void);
void SetPlayerRankBits(u32 rank, u32);

/* gives the player another rank and says so */
s32 EventRankNotify(const u16 *args) {
    u16 rank = args[0];
    s32 done = 0;
    char *text = UnkRam_0203B610;

    if (!RoomState.command_started) {
        ReplaceStringInTemplate2(text, str_your_title_is_now_5_s_7, GetRankTitle(rank));
        StartMessage(text, 12);
        RoomState.command_started = 1;
    }
    if (RunMessage() == 5) {
        SetPlayerRankBits(rank, 1);
        done = 1;
    }
    return done;
}
