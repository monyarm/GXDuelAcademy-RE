#include "global.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "structs/RoomState.h"
#include "structs/SaveData.h"

extern char UnkRam_0203B610[];

void F_080E2048(char *dst, const char *template, u32 number, u32, u32);
void StartMessage(const char *text, u32 size);
u32 RunMessage(void);
void DecrementDP(u32 points);

/* takes Duel Points (ten thousands, rest) away and says so */
s32 EventLoseDp(const u16 *args) {
    u32 points = args[1] + args[0] * 10000;
    u32 done = 0;
    char *text = UnkRam_0203B610;

    if (points > SaveData.duel_points) {
        points = SaveData.duel_points;
        if (points == 0) return 1;
    }
    if (!RoomState.command_started) {
        F_080E2048(text, str_lost_2_6_d_7_7, points, 0, 0);
        StartMessage(text, 12);
        RoomState.command_started = 1;
    }
    if (RunMessage() == 5) {
        DecrementDP(points);
        done = 1;
    }
    return done;
}
