#include "global.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0[6];
    u8 unk_6_0:4;
    u8 unk_6_4:2;
} UnkRam_02020C88;

s32 CheckDuelPhaseValid(void) {
    switch (SysState.duel_kind) {
        case 3:
            return 1;
        case 1:
            if (UnkRam_02020C88.unk_6_4) return 1;
    }
    return 0;
}
