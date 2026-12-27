#include "global.h"
#include "audio_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"

void TributeCard(u32 player, u32 location, u32 source);
void AddEffectTarget(struct CardEffectArgs *args, u32 target);
void QueueShowCardCutIn(u32 player, u32 location);

/* Tributes a monster, then picks a Fusion Monster of the same Level */
s32 SelectTargetMetamorphosis(struct CardEffectArgs *args) {
    u32 location;
    u32 level;

    switch (EffectContext.select_target_step) {
        case 0:
            args->target_count = 0;
            AskQuestion(str_select_monster_to_offer_as_a_tribute);
            EffectContext.select_target_step++;
            return 0;
        case 1:
            if (PickFieldLocation(PICK_MONSTER)) {
                location = DUEL_FIELD->select.picked_location;
                level = LOCATION_CARD(location).level;
                if (CountEffectCandidates(args->player, card_number_to_id[LOCATION_CARD(args->location).card],
                                          level) > 0) {
                    EffectContext.select_target_value = level;
                    TributeCard(args->player, location, LOCATION_CARD(args->location).card);
                    EffectContext.select_target_step++;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 0;
        case 2:
            AskQuestion(str_select_monster_in_the_list_to_special_su_2);
            EffectContext.select_target_step++;
            return 0;
        case 3:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                 EffectContext.select_target_value);
            EffectContext.select_target_step++;
            return 0;
    }
    AddEffectTarget(args, DuelState.chosen[0].location);
    QueueShowCardCutIn(args->player, DuelState.chosen[0].location);
    return 1;
}
