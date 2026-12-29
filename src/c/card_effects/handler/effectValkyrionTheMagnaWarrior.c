#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CountEmptyFieldSlots(u32 player);
s32 GraveyardHasMagnetWarriors(struct CardEffectArgs *args, u32 target);
s32 GetMagnetWarriorCardId(s32 index);
void RecordSpecialSummonAskPosition(u32 player, u32 location, u32 face_up, enum SummonFlags flags);

/* one of the three Magnet Warriors per step */
s32 EffectValkyrionTheMagnaWarrior(struct CardEffectArgs *args, u32 target) {
    s32 i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case EFFECT_HANDLER_STEP_START:
            if (CountEmptyFieldSlots(args->player) <= 2) return EFFECT_HANDLER_STEP_DONE;
            if (!GraveyardHasMagnetWarriors(args, target)) return EFFECT_HANDLER_STEP_DONE;
            EffectContext.handler_counter = 0;
            EffectContext.handler_step--;
        case EFFECT_HANDLER_STEP_127:
            for (i = 0; i < Duelist[args->player].graveyard_count; i++) {
                s32 location = Duelist[args->player].graveyard[i];

                if (card_number_to_id[LOCATION_CARD(location).card] ==
                    GetMagnetWarriorCardId(EffectContext.handler_counter)) {
                    RecordSpecialSummonAskPosition(args->player, location, 1,
                                                   EffectContext.handler_counter > 1u ? SUMMON_FROM_GRAVEYARD
                                                                                      : 0);
                    EffectContext.handler_counter++;
                    if (EffectContext.handler_counter < 3u) return EFFECT_HANDLER_STEP_127;
                    else return EFFECT_HANDLER_STEP_126;
                }
            }
            return EFFECT_HANDLER_STEP_DONE;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
