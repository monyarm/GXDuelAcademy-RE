#include "global.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/CardEffectArgs.h"
#include "structs/CardStats.h"
#include "structs/DuelField.h"
#include "structs/EffectContext.h"

void CleanupCardActions(void);
void ProcessCardActions(void);
void SendCardToGraveyard(s32 location, CardDestination16 destination, u16 by);
s32 FindCardInZones(enum CardId card, s32 except, u16 players, enum ZoneMask zones, enum CardStateMask states,
                    s32 flags, u8 *location);
void QueueHighlightCard(u32 player, u32 location);
void GainLifePoints(s32 player, s32 points);
s32 TryTriggerCardEffect(u32 trigger, u32 value);
void TriggerCardEffectEvent(u32 player, u16 event, u32 cards);

/* the monster `target` gets the Equip Card: Morale Boost gives Life Points for it, Gearfried the Iron Knight destroys
   it, and it starts the effect of Gearfried the Swordmaster */
void EquipCard(s32 player, u16 location, u16 target) {
    s32 monster = LOCATION_CARD(target).card;
    s32 card = LOCATION_CARD(location).card;
    u8 found;
    s32 count;
    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_CARD_STATS), location);
    QueueActionParams(PLAYER_ACTION(player, ACTION_LINK_EQUIP), location, target);
    QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_CARD_STATS), target);
    if (CARD_STATS_IS_MONSTER(card_stats[LOCATION_CARD(target).card]) &&
        CARD_STATS_RACE(card_stats[LOCATION_CARD(location).card]) == TYPE_SPELL &&
        CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) == SUBTYPE_EQUIP) {
        found = LOCATION_NONE;
        count = FindCardInZones(CARD_MORALE_BOOST, LOCATION_NONE, 3, ZONE_MASK_SPELL_TRAP,
                                STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 0, &found);
        if (count > 0 && found != LOCATION_NONE) {
            QueueHighlightCard(player, found);
            GainLifePoints(LOCATION_PLAYER(LOCATION_CARD(location).zone), count * 1000);
        }
    }
    switch (card_number_to_id[monster]) {
        case CARD_GEARFRIED_THE_IRON_KNIGHT:
            QueueActionParams(PLAYER_ACTION(player, ACTION_HIGHLIGHT_CARD), target, 1);
            CleanupCardActions();
            SendCardToGraveyard(location, CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD, target);
            switch (card_number_to_id[card]) {
                case CARD_PREMATURE_BURIAL:
                case CARD_AUTONOMOUS_ACTION_UNIT:
                    SendCardToGraveyard(target, CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD, location);
            }
            ProcessCardActions();
            return;
        case CARD_GEARFRIED_THE_SWORDMASTER:
            switch (card_number_to_id[LOCATION_CARD(location).card]) {
                case CARD_SNATCH_STEAL:
                case CARD_AUTONOMOUS_ACTION_UNIT:
                    TryTriggerCardEffect(EFFECT_TRIGGER(LOCATION_PLAYER(LOCATION_CARD(location).zone),
                                                        CARD_EFFECT_EVENT_EQUIPPED, ORIGIN_MONSTER, target),
                                         HALVES(location, target));
                    break;
                default:
                    TryTriggerCardEffect(EFFECT_TRIGGER(LOCATION_PLAYER(LOCATION_CARD(target).zone),
                                                        CARD_EFFECT_EVENT_EQUIPPED, ORIGIN_MONSTER, target),
                                         HALVES(location, target));
                    break;
            }
            break;
    }
    if (EffectContext.unused_2D4[1].unused_14 == 0)
        TriggerCardEffectEvent(DUEL_FIELD->select.turn_player, CARD_EFFECT_EVENT_EQUIPPED,
                               HALVES(location, target));
}
