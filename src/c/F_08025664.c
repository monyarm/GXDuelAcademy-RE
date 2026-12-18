#include "global.h"
#include "structs/PlayerDuelData.h"

u32 F_08025664(u32 a0) {
    PlayerDuelData.unk_4 = a0;
    ((s32 *)&PlayerDuelData)[2755] = a0;
    return a0;
}
