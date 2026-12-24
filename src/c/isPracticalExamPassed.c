#include "global.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"

/* 1 if the practical exam `SysState.duel` is passed */
s32 IsPracticalExamPassed(void) {
    switch (SysState.duel) {
        case 0:
            if (Duelist[1].battle_damage > 7999u && Duelist[1].monsters_destroyed_in_battle > 9) return 1;
            break;
        case 1:
            if (Duelist[0].spells_used > 9u) return 1;
            break;
        case 2:
            if (Duelist[0].traps_used > 9u) return 1;
            break;
        case 3:
            if ((u32)(Duelist[1].total_damage - Duelist[1].battle_damage) > 7999) return 1;
            break;
        case 4:
            if (Duelist[0].fusion_summons > 5u) return 1;
            break;
        case 5:
            if (Duelist[0].ritual_summons > 4u) return 1;
            break;
        case 6:
            if (Duelist[0].special_summons > 9u) return 1;
            break;
    }
    return 0;
}
