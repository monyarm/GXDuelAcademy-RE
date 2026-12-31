#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelField.h"

void QueueActionParams(enum Action action, u32 a, u32 b);
u16 RewindBattleIfInvalid(void);
void TriggerCardEffectEvent(s32 player, u32 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
void QueueShowSummonFromHand(u32 player, u32 location);
void QueueShowDeckTopCard(u32 player, u32 location);
void QueueHighlightCard(u32 player, u32 location);
void InflictDamage(u32 player, u32 amount);
void ActionMoveCard(u32 location, u32 place);
void EquipCard(u32 player, u32 location, u32 target);
s32 IsFlipEffectMonster(u16 card);
s32 CountCardInZones(enum CardId, s32, u16, enum ZoneMask, enum CardStateMask, s32);
u16 HasZoneForSpellTrap(u32 player, u16 card);
s32 FindEmptySpellTrapZone(u32 player);

#define NUMBER(location)      card_number_to_id[LOCATION_CARD(location).card]
#define IS_ON_FIELD(location) (PLACE_ZONE(LOCATION_CARD(location).zone) == ZONE_MONSTER)

/* the attacker's effect instead of the battle: it has attacked, and the battle goes on at substep 5 */
#define TRIGGER_ATTACKER()                                                                               \
    TriggerCardEffectEventAtLocation(EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION, \
                                                    ORIGIN_MONSTER, BattleState.attacker),               \
                                     HALVES(BattleState.attacker, BattleState.target));                  \
    QueueActionParam(PLAYER_ACTION(player, ACTION_FORBID_ATTACK), BattleState.attacker);                 \
    QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker,                 \
                      CARD_FLAG_POSITION_FIXED);                                                         \
    BattleState.substep = 5;                                                                             \
    return 0
#define REWIND_IF_INVALID()                   \
    if (RewindBattleIfInvalid()) {            \
        BattleState.step = BATTLE_STEP_START; \
        BattleState.substep = 0;              \
        return 0;                             \
    }

/* step of a battle: the effects before the damage calculation, and the flip of a face-down target */
u16 ResolveBattleStart(s32 player) {
    switch (BattleState.substep) {
        case 0:
            if (BattleState.direct_attack) {
                TriggerCardEffectEvent(OPPONENT(player), CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION,
                                       HALVES(BattleState.attacker, LOCATION_NONE));
                BattleState.substep = 4;
                return 0;
            }
            switch (NUMBER(BattleState.attacker)) {
                case CARD_8_CLAWS_SCORPION:
                    if (!LOCATION_CARD(BattleState.target).face_up &&
                        LOCATION_CARD(BattleState.target).defense_position &&
                        IS_ON_FIELD(BattleState.attacker)) {
                        QueueShowSummonFromHand(player, BattleState.attacker);
                        QueueActionParams(PLAYER_ACTION(player, ACTION_SET_CARD_FLAG), BattleState.attacker,
                                          CARD_FLAG_ONCE_PER_TURN_EFFECT);
                    }
                    break;
                case CARD_SASUKE_SAMURAI:
                case CARD_PALADIN_OF_WHITE_DRAGON:
                case CARD_ORD_6104:
                case CARD_ORD_6179:
                    if (!LOCATION_CARD(BattleState.target).face_up &&
                        LOCATION_CARD(BattleState.target).defense_position &&
                        IS_ON_FIELD(BattleState.attacker)) {
                        TRIGGER_ATTACKER();
                    }
                    break;
                case CARD_NINJA_GRANDMASTER_SASUKE:
                    if (LOCATION_CARD(BattleState.target).face_up &&
                        LOCATION_CARD(BattleState.target).defense_position &&
                        IS_ON_FIELD(BattleState.attacker)) {
                        TRIGGER_ATTACKER();
                    }
                    break;
            }
            BattleState.substep++;
            /* and on at once */
        case 1:
            REWIND_IF_INVALID();
            BattleState.target_defense_position = LOCATION_CARD(BattleState.target).defense_position;
            BattleState.target_face_up = LOCATION_CARD(BattleState.target).face_up;
            if (!BattleState.target_face_up) {
                QueueActionParams(ACTION_FLIP_CARD, BattleState.target, 0);
                QueueShowDeckTopCard(player, BattleState.target);
            } else {
                if (NUMBER(BattleState.attacker) == CARD_DRILLROID &&
                    LOCATION_CARD(BattleState.target).defense_position) {
                    TRIGGER_ATTACKER();
                }
                BattleState.substep++;
            }
            BattleState.substep++;
            return 0;
        case 2:
            REWIND_IF_INVALID();
            BattleState.target_battle_effect = IsFlipEffectMonster(LOCATION_CARD(BattleState.target).card);
            if (CountCardInZones(CARD_ROYAL_COMMAND, LOCATION_NONE, PLAYER_MASK_BOTH, ZONE_MASK_SPELL_TRAP,
                                 STATE_ACTIVE, 1))
                BattleState.target_battle_effect = 0;
            if (NUMBER(BattleState.attacker) == CARD_DRILLROID &&
                LOCATION_CARD(BattleState.target).defense_position) {
                TRIGGER_ATTACKER();
            }
            switch (NUMBER(BattleState.target)) {
                case CARD_ORD_5373:
                case CARD_ORD_5379:
                case CARD_DARK_DUST_SPIRIT:
                case CARD_TSUKUYOMI:
                case CARD_MARSHMALLON:
                case CARD_OJAMA_KING:
                    BattleState.target_battle_effect = 1;
                    break;
                case CARD_BLAST_SPHERE:
                case CARD_KISEITAI:
                    /* the attacked monster becomes an Equip Card on the attacker, which calls the battle off */
                    if (LOCATION_CARD(BattleState.target).defense_position &&
                        HasZoneForSpellTrap(OPPONENT(player), LOCATION_CARD(BattleState.target).card)) {
                        s32 zone = FindEmptySpellTrapZone(OPPONENT(player));

                        QueueShowSummonFromHand(player, BattleState.target);
                        ActionMoveCard(BattleState.target,
                                       CARD_PLACE(OPPONENT(player), ZONE_SPELL_TRAP, zone, 1, 0));
                        EquipCard(OPPONENT(player), BattleState.target, BattleState.attacker);
                        BattleState.attack_negated = 1;
                        BattleState.sides[0].destroyed = 0;
                        BattleState.sides[1].destroyed = 0;
                        BattleState.sides[0].damage = 0;
                        BattleState.sides[1].damage = 0;
                        BattleState.target_battle_effect = 0;
                        return 1;
                    }
                    BattleState.target_battle_effect = 0;
                    break;
            }
            BattleState.substep++;
            return 0;
        case 3:
            REWIND_IF_INVALID();
            if (NUMBER(BattleState.target) == CARD_REFLECT_BOUNDER &&
                !LOCATION_CARD(BattleState.target).defense_position) {
                QueueHighlightCard(OPPONENT(player), BattleState.target);
                InflictDamage(player, LOCATION_CARD(BattleState.attacker).atk);
                if ((u32)Duelist[player].life_points <= LOCATION_CARD(BattleState.attacker).atk) {
                    BattleState.step = BATTLE_STEP_END;
                    return 1;
                }
            }
            TriggerCardEffectEvent(OPPONENT(player), CARD_EFFECT_EVENT_BEFORE_DAMAGE_CALCULATION,
                                   HALVES(BattleState.attacker, BattleState.target));
            BattleState.substep++;
            return 0;
        case 4:
            if (NUMBER(BattleState.attacker) == CARD_DISC_FIGHTER &&
                LOCATION_CARD(BattleState.target).defense_position &&
                (u32)LOCATION_CARD(BattleState.target).def >= 2000) {
                TRIGGER_ATTACKER();
            }
            return 1;
        case 5:
            if (LOCATION_CARD(BattleState.target).zone == PLAYER_ZONE(OPPONENT(player) & 1, ZONE_MONSTER)) {
                BattleState.substep = 1;
                return 0;
            }
            BattleState.step = BATTLE_STEP_DESTRUCTION;
            BattleState.substep = 0;
            return 1;
    }
    return 1;
}
