#include "global.h"
#include "structs/LinkMatch.h"
#include "structs/SysState.h"

u16 IsDuelTimed(void) {
    switch (SysState.duel_kind) {
        case DUEL_KIND_POOL:
            return 1;
        case DUEL_KIND_LINK:
            if (LinkMatch.time_limit) return 1;
    }
    return 0;
}
