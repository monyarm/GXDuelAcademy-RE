#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
s32 IsDuelTimed(void);

/* the time warning of a player: starts at 300, 180, 60 and 10 and is on for the next 10; 1 while it is */
s32 IsTimeWarningOn(s32 player, u32 time) {
    u16 bit;

    if ((SysState.duel_kind != DUEL_KIND_POOL || player == 0) && IsDuelTimed()) {
        bit = player ? FIELD_TIME_WARNING_OPPONENT : FIELD_TIME_WARNING;
        switch (time) {
            case 10:
            case 60:
            case 180:
            case 300:
                DuelFieldState.flags |= bit;
                DuelFieldState.time_warning_start[player] = time;
        }
        if (DuelFieldState.flags & bit) {
            if (time > (u32)(DuelFieldState.time_warning_start[player] - 10)) return 1;
            DuelFieldState.flags &= ~bit;
        }
    }
    return 0;
}
