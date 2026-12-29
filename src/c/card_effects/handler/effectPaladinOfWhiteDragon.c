#include "global.h"
#include "card_ids.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/card.h"
#include "game/duel.h"

s32 ConditionPaladinOfWhiteDragon(struct CardEffectArgs *args, u32 target);
EffectHandlerStep16 EffectSasukeSamurai(struct CardEffectArgs *args, u32 target);
void TributeCard(u32 player, u32 location, u32 source);

/* destroys a face-down monster it attacks; Tributed, it Special Summons a Blue-Eyes White Dragon from the hand or the
   Deck, and no Blue-Eyes White Dragon may attack that turn */
EffectHandlerStep16 EffectPaladinOfWhiteDragon(struct CardEffectArgs *args, u32 target) {
    s32 player, i;

    if (args->negated) return EFFECT_HANDLER_STEP_DONE;
    switch (args->event) {
        case 0:
            break;
        case 17:
            return EffectSasukeSamurai(args, target);
        default:
            return 1;
    }
    switch (EffectContext.handler_step) {
        case 128:
            if (!ConditionPaladinOfWhiteDragon(args, target)) return EFFECT_HANDLER_STEP_DONE;
            TributeCard(args->player, args->location, LOCATION_CARD(args->location).card);
            return 127;
        case 127:
            AskQuestion(str_select_monster_in_the_list_to_special_su_3);
            return 126;
        case 126:
            FusionSummonDialogue(args->player, 18, CARD_PALADIN_OF_WHITE_DRAGON, 0);
            return 125;
        case 125:
            RecordSpecialSummonAskPosition(args->player, DuelState.chosen[0].location, 1, 0);
            if (LOCATION_SLOT(LOCATION_CARD(DuelState.chosen[0].location).zone) == ZONE_DECK) return 120;
            return 124;
        case 124:
            for (player = 0; player <= 1; player++)
                for (i = 0; i < Duelist[player].slots_used; i++)
                    if (LOCATION_SLOT(Duelist[player].cards[i].zone) == ZONE_MONSTER &&
                        card_number_to_id[Duelist[player].cards[i].card] == CARD_BLUE_EYES_WHITE_DRAGON)
                        QueueActionParams(PLAYER_ACTION(args->player, ACTION_SET_CARD_FLAG),
                                          (u16)LOCATION(player, i), 25);
            break;
        case 120:
            QueueAction(PLAYER_ACTION(args->player, ACTION_SHUFFLE_DECK));
            return 124;
    }
    return EFFECT_HANDLER_STEP_DONE;
}
