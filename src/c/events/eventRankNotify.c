#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/RoomState.h"
#include "game/message.h"

extern char MessageText[];

const char *GetRankTitle(u16 rank);
void ReplaceStringInTemplate2(char *dst, const char *template, const char *text);
void SetPlayerRankBits(u32 rank, u32);

s32 EventRankNotify(const u16 *args) {
    u16 rank = args[0];
    s32 done = 0;
    char *text = MessageText;

    if (!RoomState.command_started) {
        ReplaceStringInTemplate2(text, str_your_title_is_now_5_s_7, GetRankTitle(rank));
        StartMessage(text, 12);
        RoomState.command_started = 1;
    }
    if (RunMessage() == MESSAGE_CLOSED) {
        SetPlayerRankBits(rank, 1);
        done = 1;
    }
    return done;
}
