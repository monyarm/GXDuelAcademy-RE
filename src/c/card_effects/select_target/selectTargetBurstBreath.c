#include "global.h"
#include "audio_ids.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

s32 SelectTargetBurstBreath(struct CardEffectArgs *args) {
    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_your_monster_to_offer);
            EffectContext.select_target_step++;
            break;
        default:
            if (PickFieldLocation(PICK_MONSTER)) {
                s32 location = DUEL_FIELD->select.picked_location;
                if (CanTargetBurstBreath(args, location)) {
                    TributeCard(args->player, location, LOCATION_CARD(args->location).card);
                    if (LOCATION_CARD(location).face_up)
                        AddEffectTargetU16(args, LOCATION_CARD(location).atk);
                    else
                        AddEffectTargetU16(args,
                                           CARD_STATS_ATK(card_stats[LOCATION_CARD(location).card]) * 10);
                    return 1;
                }
                PlaySfx(SOUND_ERROR);
            }
            break;
    }
    return 0;
}
