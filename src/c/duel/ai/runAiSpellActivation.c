#include "global.h"
#include "card_ids.h"
#include "characters.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/ActionQueue.h"
#include "structs/AiState.h"
#include "structs/AiWork.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"
#include "structs/DuelQuote.h"
#include "structs/SysState.h"

s32 CanPayLifePoints(u32 player, s32 location, u32 cost);
const char *GetCardName(u32 location);
s32 FindEmptySpellTrapZone(u32 player);
void ActionMoveCard(u32 location, u32 place);
void PayForChainEnergy(u32 player);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);
u16 TestCardFlagAt(u32 location, enum CardFlag flag);
u16 FindHandCardForAi(u32 player, u32 id);
u16 AiWantsToActivate(u32 player, u32 location);
u16 FindAiActivatableFieldCard(u32 player, u32 id);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, u32 how, u32 source);
s32 GetCardLocationAtSlot(u32 player, u32 zone, u32 index);
void QueueHighlightCard(u32 player, u32 location);
void InflictDamage(u32 player, u32 amount);
extern const u16 ai_group_spell_priority_a[59];
extern const u16 ai_group_spell_priority_b[56];

enum AiSpellStep
{
    AI_SPELL_FIND_IN_HAND = 0,
    AI_SPELL_FIND_ON_FIELD = 1,
    AI_SPELL_MOVE_TO_FIELD = 10,
    AI_SPELL_WAIT = 11,
    AI_SPELL_ACTIVATE = 12,
    AI_SPELL_DONE = 13,
};

/* a step of the AI's activation of the first card it can and wants to use of one of its two lists, from its hand or
   Set on its field; 1 when a card has been activated */
s32 RunAiSpellActivation(u16 use_list_b) {
    s32 count = ARRAY_SIZE(ai_group_spell_priority_a);
    const u16 *cards;
    s32 i;
    s32 location;

    if (use_list_b) count = ARRAY_SIZE(ai_group_spell_priority_b);
    cards = ai_group_spell_priority_a;
    if (use_list_b) cards = ai_group_spell_priority_b;
    switch (AiState.action_substep) {
        case AI_SPELL_FIND_IN_HAND:
            for (i = 0; i < count; i++) {
                location = FindHandCardForAi(1, cards[i]);
                if (location != LOCATION_NONE && AiWantsToActivate(1, location) &&
                    CanPayLifePoints(1, location, 0)) {
                    AiWork.activation_location = location;
                    AiState.action_substep = AI_SPELL_MOVE_TO_FIELD;
                    return 0;
                }
            }
            AiState.action_substep++;
        case AI_SPELL_FIND_ON_FIELD:
            for (i = 0; i < count; i++) {
                s32 wanted, slot, trigger;

                location = FindAiActivatableFieldCard(1, cards[i]);
                if (location == LOCATION_NONE) continue;
                wanted = 1;
                switch (card_number_to_id[LOCATION_CARD(location).card]) {
                    case CARD_MYSTICAL_SPACE_TYPHOON:
                        wanted = 0;
                        for (slot = 5; !wanted && slot < 10; slot++)
                            if (DUEL_FIELD->select.field[0][slot] != LOCATION_NONE) wanted = 1;
                        break;
                }
                if (!wanted) continue;
                if (!LOCATION_CARD(location).face_up)
                    QueueActionParam(PLAYER_ACTION(1, ACTION_FLIP_CARD), location);
                trigger = location & 0xFF;
                trigger |= EFFECT_TRIGGER(1, 0, ORIGIN_SET, 0);
                TriggerCardEffectEventAtLocation(trigger, 0);
                return 1;
            }
            AiState.action_substep++;
            return 0;
        case AI_SPELL_DONE:
            return 1;
        case AI_SPELL_MOVE_TO_FIELD:
            SayDuelQuote(SysState.duel_opponent, QUOTE_SPELL, GetCardName(AiWork.activation_location), NULL);
            AiWork.spell_trap_slot = FindEmptySpellTrapZone(1);
            if (CARD_STATS_RACE(card_stats[LOCATION_CARD(AiWork.activation_location).card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(AiWork.activation_location).card]) ==
                    SUBTYPE_FIELD) {
                CleanupCardActions();
                if (DUEL_FIELD->select.field[1][10] != LOCATION_NONE)
                    SendCardToGraveyard(DUEL_FIELD->select.field[1][10],
                                        CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD,
                                        AiWork.activation_location);
                ProcessCardActions();
                AiWork.spell_trap_slot = 10;
                ActionMoveCard(AiWork.activation_location, CARD_PLACE(1, ZONE_FIELD, 0, 1, 0));
            } else
                ActionMoveCard(AiWork.activation_location,
                               CARD_PLACE(1, ZONE_SPELL_TRAP, AiWork.spell_trap_slot, 1, 0));
            PayForChainEnergy(1);
            AiState.action_substep++;
            return 0;
        case AI_SPELL_WAIT:
            AiState.action_substep++;
            return 0;
        case AI_SPELL_ACTIVATE:
            if (TestCardFlagAt(AiWork.activation_location, CARD_FLAG_TAKEN_BY_GRAVEROBBER) &&
                (AiWork.activation_location & LOCATION_PLAYER_BIT)) {
                for (i = 0; i < 5; i++) {
                    s32 robber = GetCardLocationAtSlot(1, ZONE_SPELL_TRAP, i);

                    if (robber != LOCATION_NONE &&
                        card_number_to_id[LOCATION_CARD(robber).card] == CARD_ORD_4985) {
                        QueueHighlightCard(1, robber);
                        break;
                    }
                }
                InflictDamage(1, 2000);
            }
            TriggerCardEffectEventAtLocation(
                EFFECT_TRIGGER(1, 0, ORIGIN_HAND, LOW_BYTE(AiWork.activation_location)), 0);
            AiState.action_substep++;
            return 0;
        default:
            AiState.action_state++;
            break;
    }
    return 0;
}
