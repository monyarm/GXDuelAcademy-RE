#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CostKingOfTheSkullServants(struct CardEffectArgs *args) {
    char text[256];
    switch (EffectContext.cost_step) {
        case 0:
            if (args->player) return 1;
            AskQuestion(str_select_1_monster_in_the_list_to_remove_f);
            EffectContext.cost_step++;
            return 0;
        case 1:
            FusionSummonDialogue(args->player, 18, card_number_to_id[LOCATION_CARD(args->location).card],
                                 args->location);
            EffectContext.cost_step++;
            return 0;
        default:
            BanishCard(args->player, DuelState.chosen[0].location, LOCATION_CARD(args->location).card);
            return 1;
    }
}
