#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "characters.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/AiState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/SysState.h"

s32 CanPayLifePoints(u32 player, s32 location, u32 cost);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 place);
void PayForChainEnergy(u32 player);
s32 CountCardInHand(u32 player, enum CardId card);
void TriggerCardEffectEvent(u32 player, u16 event, u8 value);
s32 Random(void);

#define RACE_OF(card) CARD_STATS_RACE(card_stats[card])

/* sets `found` if the player has a card of this type in a Spell & Trap Zone */
#define FIND_PLAYERS_FIELD_CARD(type, found)                                                \
    for (i = 0; i < 2; i++) {                                                               \
        for (k = 0; k < Duelist[i].slots_used; k++) {                                       \
            u16 place = Duelist[i].cards[k].zone;                                           \
            s32 owner = LOCATION_PLAYER(place);                                             \
            s32 zone = PLACE_ZONE(place);                                                   \
            s32 other = Duelist[i].cards[k].card;                                           \
                                                                                            \
            if (owner == 0 && zone == ZONE_SPELL_TRAP && RACE_OF(other) == type) found = 1; \
        }                                                                                   \
    }

/*
 * The AI's End Phase: sets the Traps of its hand, and the Spells worth setting. For the Traps that answer one
 * kind of card it looks into the player's hand or at the player's field first, face-down cards too. 1 when it is done.
 */
s32 RunAiEndPhaseStep(void) {
    s32 roll;

    switch (AiState.action_state) {
        case 0:
            AiState.action_substep = 0;
            AiState.action_state++;
        case 1:
            for (; AiState.action_substep < Duelist[1].hand_count; AiState.action_substep++) {
                s32 location = Duelist[1].hand[AiState.action_substep];
                s32 card = LOCATION_CARD(location).card;
                s32 free_zone = FindEmptySpellTrapZone(1);
                u8 worth_setting = 0;
                s32 i, k;

                if (!CanPayLifePoints(1, location, 0)) {
                    AiState.action_state++;
                    return 0;
                }
                if (free_zone < 0) return 1;
                switch (card_number_to_id[card]) {
                    case CARD_WHITE_HOLE:
                        worth_setting = CountCardInHand(0, CARD_DARK_HOLE) > 0;
                        break;
                    case CARD_ANTI_RAIGEKI:
                        worth_setting = CountCardInHand(0, CARD_RAIGEKI) > 0;
                        break;
                    case CARD_CALL_OF_THE_DARK:
                        worth_setting = CountCardInHand(0, CARD_MONSTER_REBORN) > 0;
                        break;
                    case CARD_MAGIC_JAMMER:
                    case CARD_IMPERIAL_ORDER:
                        FIND_PLAYERS_FIELD_CARD(TYPE_SPELL, worth_setting)
                        for (i = 0; i < Duelist[0].hand_count; i++) {
                            s32 held = LOCATION_CARD(Duelist[0].hand[i]).card;

                            if (RACE_OF(held) == TYPE_SPELL) worth_setting = 1;
                        }
                        break;
                    case CARD_SEVEN_TOOLS_OF_THE_BANDIT:
                    case CARD_ROYAL_DECREE:
                        FIND_PLAYERS_FIELD_CARD(TYPE_TRAP, worth_setting)
                        break;
                    case CARD_LIMITER_REMOVAL:
                        continue;
                    default:
                        switch (RACE_OF(card)) {
                            case TYPE_TRAP:
                                goto set_card;
                            case TYPE_SPELL:
                                if (CARD_STATS_SUBTYPE(card_stats[card]) == SUBTYPE_QUICK_PLAY &&
                                    card_number_to_id[card] == CARD_SCAPEGOAT)
                                    worth_setting = 1;
                                if (card_number_to_id[card] == CARD_BLACK_PENDANT) goto set_card;
                                break;
                            default:
                                continue;
                        }
                        break;
                }
                if (worth_setting) {
                set_card:
                    ActionMoveCard(location, CARD_PLACE(1, ZONE_SPELL_TRAP, free_zone, 0, 0));
                    PayForChainEnergy(1);
                    TriggerCardEffectEvent(1, CARD_EFFECT_EVENT_SPELL_TRAP_SET, location);
                    return 0;
                }
            }
            AiState.action_state++;
            return 0;
        case 2:
            TriggerCardEffectEvent(0, MAIN_PHASE_END, 0);
            AiState.action_state++;
            return 0;
        default:
            roll = Random();
            if (roll == roll / 4 * 4) SayDuelQuote(SysState.duel_opponent, QUOTE_END_TURN, 0, NULL);
            return 1;
    }
}
