#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

u16 TestCardFlagAt(u32 location, enum CardFlag flag);
void QueueActionParams(enum Action action, u32 a, u32 b);
void CleanupCardActions(void);
void ProcessCardActions(void);
void QueueShowSummonFromHand(u32 player, u32 location);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 by);
void ActionMoveCard(u32 location, u32 place);
void RequestRandomDiscard(u32 player, u32 cause, u32 count);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
void TriggerBattleDestroyEffects(s32 player, s32 location, s32 destroyed, s32 atk, s32 def);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
s32 FindCardInZones(enum CardId card, s32 except, u16 players, enum ZoneMask zones, enum CardStateMask states,
                    s32 first_only, u8 *location);
s32 FindFreeMonsterZone(u32 player, u32 skip);
s32 FindEquippedUnion(s32 location);
s32 GetLinkedSpellTrap(s32 location);

#define NUMBER(location)  card_number_to_id[LOCATION_CARD(location).card]
#define IS_GONE(location) (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_NONE)

/* in battle a monster equipped with a Union Monster stays: only the Union Monster is destroyed */
#define STAY_ON_FIELD(player, location)                                                              \
    destination = 0; /* not sent anywhere */                                                         \
    ActionMoveCard(location, CARD_PLACE(player, ZONE_MONSTER, zone, LOCATION_CARD(location).face_up, \
                                        LOCATION_CARD(location).defense_position))

/* the attacker that stays may not attack or change its position again this turn */
#define ATTACKER_STAYS()                                                                 \
    STAY_ON_FIELD(player, BattleState.attacker);                                         \
    QueueActionParam(PLAYER_ACTION(player, ACTION_FORBID_ATTACK), BattleState.attacker); \
    QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker, \
                      CARD_FLAG_POSITION_FIXED)

/* the player's Decayed Commander has won with Zombie Tiger as its Union Monster: the other discards a card */
#define DISCARD_BY_ZOMBIE_TIGER(player, other, commander, tiger)                                     \
    if (CountLinkedCardsNamed(commander, CARD_ZOMBIE_TIGER, 1, MASK_BIT(CARD_LINK_UNION)) &&         \
        Duelist[other].hand_count) {                                                                 \
        FindCardInZones(CARD_ZOMBIE_TIGER, LOCATION_NONE, PLAYER_MASK(player), ZONE_MASK_SPELL_TRAP, \
                        STATE_FACE_UP | STATE_ATTACK, 1, &tiger);                                    \
        if (tiger != LOCATION_NONE) QueueShowSummonFromHand(player, tiger);                          \
        RequestRandomDiscard(other, 1, 1);                                                           \
    }

/* `card` destroyed a monster, or `card` was destroyed */
#define TRIGGER_DESTRUCTION(player, card, destroyed)                                 \
    TriggerCardEffectEventAtLocation(                                                \
        EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_DAMAGE_STEP, ORIGIN_MONSTER, card), \
        HALVES(destroyed, LOCATION_NONE))

/* attacks twice: the second attack is over */
#define END_SECOND_ATTACK()                                                                        \
    switch (NUMBER(BattleState.attacker)) {                                                        \
        case CARD_BLACK_LUSTER_SOLDIER_ENVOY_OF_THE_BEGINNING:                                     \
        case CARD_ELEMENT_DRAGON:                                                                  \
            QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), BattleState.attacker, \
                              CARD_FLAG_ONCE_PER_TURN_EFFECT_2);                                   \
    }

#if REGION_JP
#define IS_INSECT_QUEEN_READY(location) TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT)
#else
#define IS_INSECT_QUEEN_READY(location) !TestCardFlagAt(location, CARD_FLAG_ONCE_PER_TURN_EFFECT)
#endif

/* step of a battle: sends the destroyed monsters to the Graveyard, or keeps or banishes them as their effects say */
u16 ResolveBattleDestruction(s32 player) {
    u8 tiger, other_tiger;

    switch (BattleState.substep) {
        case 0:
            if (BattleState.attack_negated) return 1;
            if (BattleState.direct_attack) {
                END_SECOND_ATTACK();
                return 1;
            }
            CleanupCardActions();
            if (IS_GONE(BattleState.target)) {
                s32 equip = LOCATION_NONE;
                s32 destination = CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD;
                s32 zone;

                switch (NUMBER(BattleState.attacker)) {
                    case CARD_INSECT_QUEEN:
                        if (IS_INSECT_QUEEN_READY(BattleState.attacker)) {
                            QueueShowSummonFromHand(player, BattleState.attacker);
                            QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG),
                                              BattleState.attacker, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                        }
                        break;
                    case CARD_MYSTICAL_BEAST_SERKET:
                    case CARD_LESSER_FIEND:
                    case CARD_D_D_CRAZY_BEAST:
                    case CARD_DARK_MAGICIAN_OF_CHAOS:
                    case CARD_HOLY_KNIGHT_ISHZARK:
                        destination = CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED;
                        break;
                    case CARD_FIBER_JAR: /* never true: the target is gone */
                        if (!IS_GONE(BattleState.target) && BattleState.target_battle_effect) destination = 0;
                        break;
                    case CARD_DECAYED_COMMANDER:
                        DISCARD_BY_ZOMBIE_TIGER(player, OPPONENT(player), BattleState.attacker, tiger);
                        break;
                    case CARD_FENRIR:
                        TRIGGER_DESTRUCTION(player, BattleState.attacker, BattleState.target);
                        break;
                }
                switch (NUMBER(BattleState.target)) {
                    case CARD_RELINQUISHED:
                    case CARD_THOUSAND_EYES_RESTRICT:
                        equip = GetLinkedSpellTrap(BattleState.target);
                        if (equip != LOCATION_NONE) {
                            zone = FindFreeMonsterZone(OPPONENT(player), 0);
                            if (zone != -1) {
                                STAY_ON_FIELD(OPPONENT(player), BattleState.target);
                            }
                        }
                        break;
                    case CARD_ATOMIC_FIREFLY:
                        if (BattleState.target_face_up)
                            TRIGGER_DESTRUCTION(OPPONENT(player), BattleState.target, BattleState.target);
                        break;
                }
                if (FindEquippedUnion(BattleState.target) != LOCATION_NONE) {
                    zone = FindFreeMonsterZone(OPPONENT(player), 0);
                    if (zone != LOCATION_NONE) {
                        STAY_ON_FIELD(OPPONENT(player), BattleState.target);
                    }
                }
                if (destination & CARD_MOVE_DESTROYED) {
                    SendCardToGraveyard(BattleState.target, destination | CARD_MOVE_BY(player & 1),
                                        BattleState.attacker);
                }
            } else END_SECOND_ATTACK();
            if (IS_GONE(BattleState.attacker)) {
                s32 equip = LOCATION_NONE;
                s32 destination = CARD_MOVE_DESTROYED | CARD_DESTINATION_GRAVEYARD;
                s32 zone;

                switch (NUMBER(BattleState.target)) {
                    case CARD_INSECT_QUEEN:
                        if (IS_INSECT_QUEEN_READY(BattleState.target)) {
                            QueueShowSummonFromHand(player, BattleState.target);
                            QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG),
                                              BattleState.target, CARD_FLAG_ONCE_PER_TURN_EFFECT);
                        }
                        break;
                    case CARD_MYSTICAL_BEAST_SERKET:
                    case CARD_LESSER_FIEND:
                    case CARD_D_D_CRAZY_BEAST:
                    case CARD_DARK_MAGICIAN_OF_CHAOS:
                    case CARD_HOLY_KNIGHT_ISHZARK:
                        destination = CARD_MOVE_DESTROYED | CARD_DESTINATION_REMOVED;
                        break;
                    case CARD_DECAYED_COMMANDER:
                        DISCARD_BY_ZOMBIE_TIGER(OPPONENT(player), player, BattleState.target, other_tiger);
                        break;
                    case CARD_FENRIR:
                        TRIGGER_DESTRUCTION(OPPONENT(player), BattleState.target, BattleState.attacker);
                        break;
                }
                switch (NUMBER(BattleState.attacker)) {
                    case CARD_RELINQUISHED:
                    case CARD_THOUSAND_EYES_RESTRICT:
                        equip = GetLinkedSpellTrap(BattleState.attacker);
                        if (equip != LOCATION_NONE) {
                            zone = FindFreeMonsterZone(player, 0);
                            if (zone != -1) {
                                ATTACKER_STAYS();
                            }
                        }
                        break;
                    case CARD_DECAYED_COMMANDER:
                    case CARD_X_HEAD_CANNON:
                    case CARD_Y_DRAGON_HEAD:
                    case CARD_DARK_BLADE:
                    case CARD_GIANT_ORC:
                    case CARD_VAMPIRE_ORCHIS:
                    case CARD_ORD_5590:
                    case CARD_ORD_5591:
                    case CARD_AITSU:
                        equip = FindEquippedUnion(BattleState.attacker);
                        if (equip != LOCATION_NONE) {
                            zone = FindFreeMonsterZone(player, 0);
                            if (zone != LOCATION_NONE) {
                                ATTACKER_STAYS();
                            }
                        }
                        break;
                    case CARD_ATOMIC_FIREFLY:
                        TRIGGER_DESTRUCTION(player, BattleState.attacker, BattleState.attacker);
                        break;
                }
                if (destination & CARD_MOVE_DESTROYED) {
                    SendCardToGraveyard(BattleState.attacker,
                                        destination | CARD_MOVE_BY(OPPONENT(player) & 1), BattleState.target);
                }
            }
            ProcessCardActions();
            BattleState.substep++;
            return 0;
        case 1:
            TriggerBattleDestroyEffects(player, BattleState.attacker, BattleState.target,
                                        BattleState.sides[OPPONENT(player)].atk,
                                        BattleState.sides[OPPONENT(player)].def);
            BattleState.substep++;
            return 0;
        case 2:
            TriggerBattleDestroyEffects(OPPONENT(player), BattleState.target, BattleState.attacker,
                                        BattleState.sides[player].atk, BattleState.sides[player].def);
            BattleState.substep++;
            return 0;
    }
    return 1;
}
