#include "global.h"
#include "structs/SysState.h"

extern struct
{
    u8 unk_0[6];
    u8 unk_6_0:4;
    u8 time_limit:2;
} UnkRam_02020C88;

u16 IsDuelTimed(void) {
    switch (SysState.duel_kind) {
        case DUEL_KIND_POOL:
            return 1;
        case DUEL_KIND_LINK:
            if (UnkRam_02020C88.time_limit) return 1;
    }
    return 0;
}
