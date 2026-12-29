#include "global.h"
#include "card_ids.h"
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

/* offers a monster and Special Summons a Fusion Monster, which is linked to this card */
enum EffectHandlerStep EffectSummonerOfIllusions(struct CardEffectArgs *args)
{
    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (EffectContext.handler_step) {
        case 128:
            if (args->player == 1) return EFFECT_HANDLER_STEP_DONE;
            if (CountOtherTributableMonsters(args->player, args->location, TRIBUTE_FOR_EFFECT,
                                             args->location) == 0)
                return EFFECT_HANDLER_STEP_DONE;
            AskQuestion(str_select_your_monster_to_offer);
            return 127;
        case 127:
            if (PickFieldLocation(PICK_MONSTER)) {
                u32 location = DUEL_FIELD->select.picked_location;

                if (location != args->location) {
                    TributeCard(args->player, location, LOCATION_CARD(args->location).card);
                    return 126;
                }
                PlaySfx(SOUND_ERROR);
            }
            return 127;
        case 126:
            if (CountEffectCandidates(args->player, CARD_SUMMONER_OF_ILLUSIONS, 0) == 0)
                return EFFECT_HANDLER_STEP_DONE;
            AskQuestion(str_select_monster_in_the_list_to_special_su_2);
            return 125;
        case 125:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card], 0);
            return 124;
        case 124:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
            return 123;
        case 123:
            QueueLinkCardOrZone(args->player, args->location, DuelState.chosen[0].location,
                                CARD_LINK_THIS_TURN);
            return 120;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
