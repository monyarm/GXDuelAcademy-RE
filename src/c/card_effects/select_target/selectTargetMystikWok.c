#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"
#include "structs/PromptState.h"

#ifdef REGION_JP
#define TEXT_ATK 0xCD6
#define TEXT_DEF 0xCDE
#else
#define TEXT_ATK 0xD92
#define TEXT_DEF 0xD96
#endif
s32 SelectTargetMystikWok(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_monster_to_offer_as_a_tribute);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;
                if ((u16)CanTributeCard(location, 3, args->location) && SelectEffectTarget(args, location)) {
                    AskMultiple(str_will_you_target_atk_or_def, str_will_you_target_atk_or_def + TEXT_ATK,
                                str_will_you_target_atk_or_def + TEXT_DEF, 0);
                    EffectContext.select_target_step++;
                    return 0;
                }
                PlaySfx(3);
            }
            return 0;
    }
    AddEffectTarget(args, PromptState.answer);
    if (LOCATION_CARD(args->targets[0]).face_up) {
        AddEffectTargetU16(args, LOCATION_CARD(args->targets[0]).atk);
        AddEffectTargetU16(args, LOCATION_CARD(args->targets[0]).def);
    } else {
        AddEffectTargetU16(args, CARD_STATS_ATK(card_stats[LOCATION_CARD(args->targets[0]).card]) * 10);
        AddEffectTargetU16(args, CARD_STATS_DEF(card_stats[LOCATION_CARD(args->targets[0]).card]) * 10);
    }
    TributeCard(args->player, args->targets[0], LOCATION_CARD(args->location).card);
    return 1;
}
