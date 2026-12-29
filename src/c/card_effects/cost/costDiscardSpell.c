#include "global.h"
#include "card_types.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"
#include "game/duel.h"
#include "game/effect_list.h"

s32 CostDiscardSpell(struct CardEffectArgs *args) {
    s32 i;

    switch (EffectContext.cost_step) {
        case 0:
            if (args->player == 1) return 1;
            AskQuestion(str_select_spell_card_to_discard_from_your_h);
            EffectContext.cost_step++;
            return 0;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < Duelist[args->player].hand_count; i++) {
                u32 location = Duelist[args->player].hand[i];

                if (LOCATION_U8_CARD(location).race == TYPE_SPELL && location != args->location)
                    AddLocationToCardList(location);
            }
            EffectContext.listing_location = args->location;
            OpenEffectCardList(1, LIST_CHOOSE);
            EffectContext.cost_step++;
            return 0;
        default:
            MoveCardToGraveyard(args->player, DuelState.chosen[0].location, args->location);
            return 1;
    }
}
