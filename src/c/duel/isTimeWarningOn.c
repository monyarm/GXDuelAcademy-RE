#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/SysState.h"
s32 CheckDuelPhaseValid(void);

/* the time warning of a player: starts at 300, 180, 60 and 10 and is on for the next 10; 1 while it is */
s32 IsTimeWarningOn(s32 player, u32 time) {
    u16 bit;

    if ((SysState.duel_kind != 3 || player == 0) && CheckDuelPhaseValid()) {
        bit = player ? 0x1000 : 0x800;
        switch (time) {
            case 10:
            case 60:
            case 180:
            case 300:
                DuelFieldState.flags |= bit;
                DuelFieldState.unk_10[player] = time;
        }
        if (DuelFieldState.flags & bit) {
            if (time > (u32)(DuelFieldState.unk_10[player] - 10)) return 1;
            DuelFieldState.flags &= ~bit;
        }
    }
    return 0;
}
