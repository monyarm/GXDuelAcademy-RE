#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/RoomState.h"

extern char UnkRam_0203B610[];

void F_080E2048(char *dst, const char *template, u32 number, u32, u32);
void StartMessage(const char *text, u32 size);
u32 RunMessage(void);
void IncrementDP(u32 points);

/* gives Duel Points (ten thousands, rest) and says so */
s32 EventGiveDp(const u16 *args) {
    u32 points = args[0] * 10000 + args[1];
    s32 done = 0;
    char *text = UnkRam_0203B610;

    if (!RoomState.command_started) {
        F_080E2048(text, str_gained_2_6_d_7_7, points, 0, done);
        StartMessage(text, 12);
        RoomState.command_started = 1;
    }
    if (RunMessage() == 5) {
        IncrementDP(points);
        done = 1;
    }
    return done;
}
