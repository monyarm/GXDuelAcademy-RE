#include "global.h"
#include "card_ids.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/EffectContext.h"

s32 CallCanTarget(struct CardEffectArgs *args, u32 target);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void GainLifePoints(u32 player, u32 amount);
void EquipCard(u32 player, u32 location, u32 target);
void SwitchControl(u32 location, u32 taken_zones);

/* takes control of the equipped monster; its opponent gains 1000 Life Points in each of their Standby Phases */
enum EffectHandlerStep EffectSnatchSteal(struct CardEffectArgs *args)
{
    s32 target;

    if (LOCATION_SLOT(LOCATION_CARD(args->location).zone) != ZONE_SPELL_TRAP) return EFFECT_HANDLER_STEP_DONE;
    if (args->origin == ORIGIN_FACE_UP && args->event == 2) {
        u16 target = LOCATION_CARD(args->location).link_target;

        if (TestCardFlagAt(args->location, CARD_FLAG_NEGATED)) return EFFECT_HANDLER_STEP_DONE;
        if (target == LOCATION_NONE) return EFFECT_HANDLER_STEP_DONE;
        if (LOCATION_SLOT(LOCATION_CARD(target).zone) == ZONE_MONSTER && LOCATION_CARD(target).face_up)
            GainLifePoints(OPPONENT(LOCATION_PLAYER(LOCATION_CARD(args->location).zone)), 1000);
        return EFFECT_HANDLER_STEP_DONE;
    }
    if (args->target_count == 1) {
        target = args->targets[0];
        if (!CallCanTarget(args, target)) {
            DestroyCard(args->player, args->location, args->location);
            return EFFECT_HANDLER_STEP_DONE;
        }
        EquipCard(args->player, args->location, target);
        if (card_number_to_id[LOCATION_CARD(target).card] != CARD_GEARFRIED_THE_IRON_KNIGHT &&
            !args->negated && !TestCardFlagAt(args->location, CARD_FLAG_NEGATED))
            SwitchControl(target, 0);
    }
    return EFFECT_HANDLER_STEP_DONE;
}
