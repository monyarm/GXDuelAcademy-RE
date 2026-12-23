#include "global.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"

s32 CanTargetUnionHost(struct CardEffectArgs *args, u16 target) {
    switch (LOCATION_SLOT(LOCATION_CARD(args->location).zone)) {
        case ZONE_MONSTER:
            return (u16)CanEquipUnionMonster(args->player, args->location, target);
        case ZONE_SPELL_TRAP:
            return 1;
    }
    return 0;
}
