#include "global.h"
#include "game/action.h"
#include "game/card.h"
#include "game/effect_list.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

enum EffectHandlerStep EffectExhaustingSpell(struct CardEffectArgs *args)
{
    s32 player, zone;
    u32 target;

    if (!args->negated) {
        for (player = 0; player <= 1; player++) {
            for (zone = 0; zone <= 9; zone++) {
                u8 location = DUEL_FIELD->select.field[player][zone];

                target = location;
                if (target != 0xFF && !IS_TOKEN_SLOT((u32)LOCATION_SLOT(target)) &&
                    CallCanTarget(args, target))
                    RemoveSpellCounters(
                        location,
                        Duelist[LOCATION_U8_PLAYER(target)].cards[LOCATION_SLOT(location)].spell_counters);
            }
        }
    }
    return EFFECT_HANDLER_STEP_DONE;
}
