#include "global.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"

/* 1 if the practical exam `SysState.duel` is passed */
s32 IsPracticalExamPassed(void) {
    switch (SysState.duel) {
        case 0:
            if (Duelist[1].unk_C > 7999u && Duelist[1].unk_12 > 9) return 1;
            break;
        case 1:
            if (Duelist[0].unk_14_7 > 9u) return 1;
            break;
        case 2:
            if (Duelist[0].unk_14_14 > 9u) return 1;
            break;
        case 3:
            if ((u32)(Duelist[1].unk_8 - Duelist[1].unk_C) > 7999) return 1;
            break;
        case 4:
            if (Duelist[0].power_bond_uses > 5u) return 1;
            break;
        case 5:
            if (Duelist[0].unk_14_28 > 4u) return 1;
            break;
        case 6:
            if (Duelist[0].unk_18_3 > 9u) return 1;
            break;
    }
    return 0;
}
