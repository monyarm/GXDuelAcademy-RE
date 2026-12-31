#include "global.h"
#include "structs/CardEffectArgs.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffect.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/DuelState.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"

s32 FindEmptySpellTrapZone(u32 player);
s32 FindCardEffect(u32 card);
void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(u32 location, enum CardDestination reason, u32 source);
void ActionMoveCard(u32 location, u32 place);
void PayForChainEnergy(u32 player);
u16 TestCardFlag(u32 player, u32 slot, enum CardFlag flag);
s32 GetCardLocationAtSlot(s32 player, enum Zone zone, s32 index);
void QueueHighlightCard(u32 player, u32 location);
void InflictDamage(u32 player, u32 amount);
void QueueActionParams3(enum Action action, u32 a, u32 b, u32 c);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 values);
void TriggerCardEffectEvent(u32 player, u32 event, u32 cards);

#define PASS_ON_EVENT()                                                                                    \
    TriggerCardEffectEventAtLocation(                                                                      \
        EFFECT_TRIGGER(DuelState.command_player, trigger->event, ORIGIN_HAND, DuelState.command_location), \
        HALVES(trigger->event_value, trigger->event_value_2))

/* puts a Spell or Trap from the hand on the field: to activate it (in answer to `trigger`) or face down; 1 at the end */
s32 RunSpellTrapCommand(u16 activate, u16 in_chain, struct CardEffectArgs *trigger) {
    s32 i;

    switch (DUEL_FIELD->select.command_step) {
        case 0:
            DUEL_FIELD->select.summon_cost_cards = FindEmptySpellTrapZone(DuelState.command_player);
            if (CARD_STATS_RACE(card_stats[LOCATION_CARD(DuelState.command_location).card]) == TYPE_SPELL &&
                CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(DuelState.command_location).card]) ==
                    SUBTYPE_FIELD) {
                CleanupCardActions();
                if (DUEL_FIELD->select.field[0][10] != LOCATION_NONE)
                    SendCardToGraveyard(DUEL_FIELD->select.field[0][10],
                                        CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD, LOCATION_NONE);
                ProcessCardActions();
                DUEL_FIELD->select.summon_cost_cards = 10;
                ActionMoveCard(DuelState.command_location,
                               CARD_PLACE(DuelState.command_player, ZONE_FIELD, 0, activate, 0));
            } else {
                ActionMoveCard(DuelState.command_location,
                               CARD_PLACE(DuelState.command_player, ZONE_SPELL_TRAP,
                                          DUEL_FIELD->select.summon_cost_cards, activate, 0));
            }
            PayForChainEnergy(DuelState.command_player);
            DUEL_FIELD->select.command_step++;
            return 0;
        case 1:
            DUEL_FIELD->select.command_step++;
            return 0;
        case 2:
            if (activate) {
                if (TestCardFlag(LOCATION_PLAYER(DuelState.command_location),
                                 LOCATION_SLOT(DuelState.command_location), CARD_FLAG_TAKEN_BY_GRAVEROBBER) &&
                    DuelState.command_location & LOCATION_PLAYER_BIT) {
                    for (i = 0; i < 5; i++) {
                        s32 location = GetCardLocationAtSlot(DuelState.command_player, ZONE_SPELL_TRAP, i);

                        if (location != LOCATION_NONE &&
                            card_number_to_id[LOCATION_CARD(location).card] == CARD_ORD_4985) {
                            QueueHighlightCard(DuelState.command_player, location);
                            break;
                        }
                    }
                    InflictDamage(DuelState.command_player, 2000);
                }
                if (in_chain) {
                    PASS_ON_EVENT();
                } else if (trigger == NULL) {
                    TriggerCardEffectEventAtLocation(
                        EFFECT_TRIGGER(DuelState.command_player, 0, ORIGIN_HAND, DuelState.command_location),
                        0);
                } else {
                    PASS_ON_EVENT();
                }
            } else {
                u32 location = DuelState.command_location;
                u32 card = Duelist[LOCATION_U8_PLAYER((u8)location)].cards[LOCATION_SLOT(location)].card;
                s32 effect = FindCardEffect(card);
                s32 flags = card_effect_table[effect].flags;

                if (SAVE_OPTIONS.confirm_activation && SysState.duel_kind != DUEL_KIND_POOL)
                    flags = SaveData.cards[card - 1].effect_flags;
                switch (card_number_to_id[card]) {
                    case CARD_WHITE_HOLE:
                    case CARD_CALL_OF_THE_GRAVE:
                    case CARD_ANTI_RAIGEKI:
                    case CARD_MAGIC_JAMMER:
                    case CARD_SEVEN_TOOLS_OF_THE_BANDIT:
                    case CARD_GRYPHON_WING:
                    case CARD_ROYAL_COMMAND:
                    case CARD_ORD_5263:
                    case CARD_ORD_5441:
                    case CARD_JAR_ROBBER:
                    case CARD_ANTI_SPELL:
                    case CARD_TRAP_JAMMER:
                        flags = -1;
                        break;
                    case CARD_DESTINY_BOARD:
                        flags |= 32;
                        break;
                }
                QueueActionParams3(ACTION_SET_CARD_EFFECT_FLAGS, (u16)location, WORD_PARAMS(flags));
                if (CARD_STATS_RACE(card_stats[Duelist[LOCATION_U8_PLAYER((u8)location)]
                                                   .cards[LOCATION_SLOT(location)]
                                                   .card]) == TYPE_SPELL &&
                    CARD_STATS_SUBTYPE(card_stats[Duelist[LOCATION_U8_PLAYER((u8)location)]
                                                      .cards[LOCATION_SLOT(location)]
                                                      .card]) != SUBTYPE_QUICK_PLAY)
                    QueueActionParams(ACTION_SET_CARD_FLAG, (u16)location, CARD_FLAG_SET_CARD_READY);
                TriggerCardEffectEvent(DuelState.command_player, CARD_EFFECT_EVENT_SPELL_TRAP_SET,
                                       (u16)location);
            }
            DUEL_FIELD->select.command_step++;
            return 0;
    }
    if (DUEL_FIELD->select.phase > 1u) Duelist[DuelState.command_player].has_used_spell_trap = 1;
    DUEL_FIELD->select.command_running = 0;
    return 1;
}
