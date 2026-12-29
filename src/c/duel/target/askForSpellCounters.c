#include "global.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/CardListParams.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

/* the player removes Spell Counters from their cards */
s32 AskForSpellCounters(u32 player) {
    char text[128];
    s32 i;

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            ReplaceNumberInTemplate(text, str_select_card_in_the_list_and_remove_6_d_7,
                                    DUEL_FIELD->select.request_args[0]);
            AskQuestion(text);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1:
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < 10; i++) {
                u32 location = DUEL_FIELD->select.field[player][i];
                if (location != LOCATION_NONE && !IS_TOKEN_SLOT(LOCATION_SLOT(location)) &&
                    LOCATION_U8_CARD(location).spell_counters)
                    AddLocationToCardList(location);
            }
            OpenEffectCardList(DUEL_FIELD->select.request_args[0], LIST_REMOVE_COUNTERS);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 2:
            for (i = 0; i < CardListParams.chosen_count; i++)
                RemoveSpellCounters(DuelState.chosen[i].location, DuelState.chosen[i].count);
            DUEL_FIELD->select.action_step++;
            return 0;
    }
    return 1;
}

/* the cards of the hand, or only the monsters among them; not called */
u32 CountHandCards(u32 player, u16 monsters) {
    s32 count, i;

    if (monsters == 0) return Duelist[player].hand_count;
    count = 0;
    for (i = 0; i < Duelist[player].hand_count; i++) {
        u8 location = Duelist[player].hand[i];
        if (location != LOCATION_NONE && CARD_STATS_IS_MONSTER(card_stats[LOCATION_U8_CARD(location).card]))
            count++;
    }
    return count;
}
