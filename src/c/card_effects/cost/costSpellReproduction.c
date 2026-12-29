#include "global.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"
#include "structs/EffectContext.h"

s32 CostSpellReproduction(struct CardEffectArgs *args) {
    s32 i;
    switch (EffectContext.cost_step) {
        case 0:
            AskQuestion(str_select_2_spell_cards_in_your_hand_to_dis);
            EffectContext.cost_step++;
            return 0;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < (s32)Duelist[args->player].hand_count; i++) {
                u32 location = Duelist[args->player].hand[i];
                u32 card = LOCATION_U8_CARD(location).card;
                if (CARD_STATS_RACE(card_stats[card]) == TYPE_SPELL && location != args->location)
                    AddLocationToCardList(location);
            }
            OpenEffectCardList(2, LIST_CHOOSE);
            EffectContext.cost_step++;
            return 0;
        default:
            CleanupCardActions();
            for (i = 0; i < 2; i++)
                SendCardToGraveyard(DuelState.chosen[i].location, CARD_DESTINATION_GRAVEYARD, args->location);
            ProcessCardActions();
            return 1;
    }
}
