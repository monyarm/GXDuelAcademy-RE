#include "global.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/effect_list.h"
#include "strings/system_string.h"
#include "structs/BanishCost.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"

extern const char *const attribute_names[];
#define CHOSEN(n) DuelState.chosen[n].location

u16 CanSummonByBanishing(s32 player, u32 card);
s32 FindBanishRow(u32 card);
u16 CardHasAttribute(u32 location, Attribute32 attribute);
void ReplaceNumberInTemplate(char *out, const char *template, u32 number);
void SendCardToGraveyard(u32 location, u16 flags, u16 by);

/* the cost of a monster that is summoned by removing monsters of its attributes from the Graveyard */
s32 BanishToSummon(s32 player, s32 location) {
    char part[256];
    char text[256];
    s32 row, i;
    u32 card = LOCATION_CARD(location).card;

    switch (DUEL_FIELD->select.summon_cost_step) {
        case 0:
            if (!CanSummonByBanishing(player, card)) {
                DUEL_FIELD->select.command_running = 0;
                return 0;
            }
            row = FindBanishRow(card);
            if (row == -1) {
                DUEL_FIELD->select.command_running = 0;
                return 0;
            }
            DUEL_FIELD->select.summon_cost_step++;
        case 1:
            row = FindBanishRow(card);
            DUEL_FIELD->select.summon_cost_cards =
                HALFWORD(banish_costs[row].attributes[0], banish_costs[row].attributes[1]);
            switch (banish_costs[row].count) {
                case 1:
                    ReplaceStringInTemplate2(part, str_select_6_d_7_5_s_7_monsters_to_remove_fr,
                                             attribute_names[banish_costs[row].attributes[0]]);
                    ReplaceNumberInTemplate(text, part, 1);
                    break;
                case 2:
                    if (banish_costs[row].attributes[0] == banish_costs[row].attributes[1]) {
                        ReplaceStringInTemplate2(part, str_select_6_d_7_5_s_7_monsters_to_remove_fr,
                                                 attribute_names[banish_costs[row].attributes[0]]);
                        ReplaceNumberInTemplate(text, part, 2);
                    } else {
                        ReplaceStringInTemplate2(part, str_select_5_s_7_monster_and_5_s_7_monster_t,
                                                 attribute_names[banish_costs[row].attributes[0]]);
                        ReplaceStringInTemplate2(text, part,
                                                 attribute_names[banish_costs[row].attributes[1]]);
                    }
                    break;
            }
            AskQuestion(text);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        case 2:
            row = FindBanishRow(card);
            StartEffectCardList(EFFECT_LIST_EMPTY, 0);
            for (i = 0; i < Duelist[player].graveyard_count; i++) {
                u32 other = Duelist[player].graveyard[i];

                if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(other).card]) &&
                    (CardHasAttribute(other, (u8)DUEL_FIELD->select.summon_cost_cards) ||
                     CardHasAttribute(other, HIGH_BYTE(DUEL_FIELD->select.summon_cost_cards))))
                    AddLocationToCardList(other);
            }
            OpenEffectCardList(banish_costs[row].count, LIST_CHOOSE);
            DUEL_FIELD->select.summon_cost_step++;
            return 0;
        case 3:
            row = FindBanishRow(card);
            switch (banish_costs[row].count) {
                case 1:
                    if (CardHasAttribute(CHOSEN(0), banish_costs[row].attributes[0])) {
                        DUEL_FIELD->select.summon_cost_cards = HALFWORD(CHOSEN(0), LOCATION_NONE);
                        DUEL_FIELD->select.summon_cost_step++;
                        return 0;
                    }
                    break;
                case 2:
                    if (banish_costs[row].attributes[0] == banish_costs[row].attributes[1]) {
                        if (CardHasAttribute(CHOSEN(0), banish_costs[row].attributes[0]) &&
                            CardHasAttribute(CHOSEN(1), banish_costs[row].attributes[1])) {
                            DUEL_FIELD->select.summon_cost_cards = HALFWORD(CHOSEN(0), CHOSEN(1));
                            DUEL_FIELD->select.summon_cost_step++;
                            return 0;
                        }
                    } else {
                        if (CardHasAttribute(CHOSEN(0), banish_costs[row].attributes[0]) &&
                            CardHasAttribute(CHOSEN(1), banish_costs[row].attributes[1])) {
                            DUEL_FIELD->select.summon_cost_cards = HALFWORD(CHOSEN(0), CHOSEN(1));
                            DUEL_FIELD->select.summon_cost_step++;
                            return 0;
                        }
                        if (CardHasAttribute(CHOSEN(0), banish_costs[row].attributes[1]) &&
                            CardHasAttribute(CHOSEN(1), banish_costs[row].attributes[0])) {
                            DUEL_FIELD->select.summon_cost_cards = HALFWORD(CHOSEN(0), CHOSEN(1));
                            DUEL_FIELD->select.summon_cost_step++;
                            return 0;
                        }
                    }
                    break;
            }
            {
                char wrong[256];

                ReplaceStringInTemplate2(wrong, str_that_monster_is_not_required_to_special,
                                         GetCardNameFromOrdId(card));
                AskQuestion(wrong);
            }
            DUEL_FIELD->select.summon_cost_step = 1;
            return 0;
        default:
            CleanupCardActions();
            if ((u8)DUEL_FIELD->select.summon_cost_cards != LOCATION_NONE)
                SendCardToGraveyard((u8)DUEL_FIELD->select.summon_cost_cards,
                                    CARD_MOVE_BY(player & 1) | CARD_DESTINATION_REMOVED, location);
            if (HIGH_BYTE(DUEL_FIELD->select.summon_cost_cards) != LOCATION_NONE)
                SendCardToGraveyard(HIGH_BYTE(DUEL_FIELD->select.summon_cost_cards),
                                    CARD_MOVE_BY(player & 1) | CARD_DESTINATION_REMOVED, location);
            ProcessCardActions();
            return 1;
    }
}
