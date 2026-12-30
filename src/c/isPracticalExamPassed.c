#include "global.h"
#include "structs/Duelist.h"
#include "structs/SysState.h"

/* the one in `SysState.duel` */
s32 IsPracticalExamPassed(void) {
    switch (SysState.duel) {
        case PRACTICAL_EXAM_BATTLE:
            if (Duelist[1].battle_damage > 7999u && Duelist[1].monsters_destroyed_in_battle > 9) return 1;
            break;
        case PRACTICAL_EXAM_SPELLS:
            if (Duelist[0].spells_used > 9u) return 1;
            break;
        case PRACTICAL_EXAM_TRAPS:
            if (Duelist[0].traps_used > 9u) return 1;
            break;
        case PRACTICAL_EXAM_DAMAGE:
            if ((u32)(Duelist[1].total_damage - Duelist[1].battle_damage) > 7999) return 1;
            break;
        case PRACTICAL_EXAM_FUSION:
            if (Duelist[0].fusion_summons > 5u) return 1;
            break;
        case PRACTICAL_EXAM_RITUAL:
            if (Duelist[0].ritual_summons > 4u) return 1;
            break;
        case PRACTICAL_EXAM_SPECIAL_SUMMON:
            if (Duelist[0].special_summons > 9u) return 1;
            break;
    }
    return 0;
}
