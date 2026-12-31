#include "global.h"
#include "structs/Duelist.h"
#include "card_ids.h"
#include "game/action.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/link_duel.h"
#include "structs/BattleState.h"
#include "structs/CardEffectArgs.h"
#include "structs/DuelEngine.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"
#include "structs/SysState.h"
#include "strings/system_string.h"
#include "tokens.h"

void TriggerCardEffectEvent(s32 player, u32 event, u32 cards);
void TriggerCardEffectEventAtLocation(u32 trigger, u32 cards);
s32 TryTriggerCardEffect(u32 trigger, u32 value);
void InflictBattleDamage(s32 player, u32 amount, u32 by, s32 from);
s32 GetLinkedSpellTrap(s32 location);
s32 CanPayLifePoints(u32 player, u32 location, u32 amount);
void RequestRandomDiscard(u32 player, u32 cause, u32 count);
s32 CountLinkedCardsNamed(u32 location, enum CardId card, u32 check_negated, u32 link_kinds);
s32 SummonTokenAskPosition(u32 player, u32 to_player, enum Token token);
void MoveCardToGraveyard(u32 player, u32 location, u32 source);
void PayForChainEnergy(u32 player);
void QueueLinkCardOrZone(u32 player, u32 card, u32 target, enum CardLink kind);
void ChangeBattlePosition(u32 player, u32 location, u32 turns, u32 activate_flip_effect);
void ReplaceStringInTemplate2(char *out, const char *template, const char *text);
void AskYesOrNoQuestion(const char *text);
const char *GetCardNameFromOrdId(u16 card);
s32 CanPlayerSpecialSummon(u32 player);
s32 CountEmptyFieldSlots(u32 player);
s32 FindCardInZones(enum CardId card, s32 exclude, u16 players, enum ZoneMask zones,
                    enum CardStateMask states, s32 first_only, u8 *location);
s32 CountCardInZones(enum CardId, s32, u16, enum ZoneMask, enum CardStateMask, s32);
s32 GetCardLocationAtSlot(u32 player, enum Zone zone, s32 slot);
void DestroyCard(s32 player, s32 location, u16 by);
void SendCardToGraveyard(u32 location, CardDestination16 destination, u32 by);
u32 QueueDuelCommandOneArg(u16 command, u16 a);
void CleanupCardActions(void);
void ProcessCardActions(void);

#define NUMBER(location)         card_number_to_id[LOCATION_CARD(location).card]
#define FIELD_CARD(player, zone) DUEL_FIELD->select.field[player][zone]
#define IS_CARD(location)        ((location) != LOCATION_NONE && !IS_TOKEN_SLOT_U32(LOCATION_SLOT(location)))
#define ATTACKER                 BattleState.attacker
#define TARGET                   BattleState.target
#define SIDE(player)             BattleState.sides[player]
/* the battle ends at once when `damaged` has no life points left */
#define END_IF_BEATEN(damaged, damage_of)                              \
    if ((u32)Duelist[damaged].life_points <= SIDE(damage_of).damage) { \
        BattleState.step = BATTLE_STEP_END;                            \
        return 1;                                                      \
    }
/* monsters with an effect when they inflict battle damage */
#define DAMAGE_EFFECT_CASES                \
    case CARD_WHITE_MAGICAL_HAT:           \
    case CARD_ORD_4226:                    \
    case CARD_THE_BISTRO_BUTCHER:          \
    case CARD_ORD_4775:                    \
    case CARD_AIRKNIGHT_PARSHATH:          \
    case CARD_ORD_5042:                    \
    case CARD_KYCOO_THE_GHOST_DESTROYER:   \
    case CARD_YATA_GARASU:                 \
    case CARD_YAMATA_DRAGON:               \
    case CARD_GREAT_LONG_NOSE:             \
    case CARD_HINO_KAGU_TSUCHI:            \
    case CARD_TOON_MASKED_SORCERER:        \
    case CARD_TOON_GEMINI_ELF:             \
    case CARD_FUSHI_NO_TORI:               \
    case CARD_ORD_5425:                    \
    case CARD_DON_ZALOOG:                  \
    case CARD_ASWAN_APPARITION:            \
    case CARD_MEFIST_THE_INFERNAL_GENERAL: \
    case CARD_SASUKE_SAMURAI_3:            \
    case CARD_NUBIAN_GUARD:                \
    case CARD_DARK_BLADE_THE_DRAGON_KNIGHT:

static inline u16 LocationAndZone(u8 location, u8 zone) {
    return HALFWORD(location, zone);
}
/* step of a battle: the battle damage to both players, Kuriboh, and the effects of damage and of the battle */
u16 ResolveBattleDamage(s32 player) {
    s32 i;

    switch (BattleState.substep) {
        case 0:
            if (BattleState.attack_negated) return 1;
            if (SIDE(player).damage) {
                s32 has_effect = 0;
                switch (NUMBER(ATTACKER)) {
                    case CARD_RELINQUISHED:
                        if (GetLinkedSpellTrap(ATTACKER) != LOCATION_NONE) {
                            InflictBattleDamage(player, SIDE(player).damage, TARGET, ATTACKER);
                            InflictBattleDamage(OPPONENT(player), SIDE(player).damage, TARGET, ATTACKER);
                            END_IF_BEATEN(player, player)
                            END_IF_BEATEN(OPPONENT(player), player)
                        } else {
                            InflictBattleDamage(player, SIDE(player).damage, TARGET, ATTACKER);
                            END_IF_BEATEN(player, player)
                        }
                        break;
                    case CARD_AMAZONESS_SWORDS_WOMAN:
                        QueueShowSummonFromHand(player, ATTACKER);
                        InflictBattleDamage(OPPONENT(player), SIDE(player).damage, TARGET, ATTACKER);
                        END_IF_BEATEN(OPPONENT(player), player)
                        break;
                    case CARD_AMAZONESS_FIGHTER:
                    case CARD_MONK_FIGHTER:
                        QueueShowSummonFromHand(player, ATTACKER);
                        break;
                    default:
                        InflictBattleDamage(player, SIDE(player).damage, TARGET, ATTACKER);
                        END_IF_BEATEN(player, player)
                        break;
                }
                if (!BattleState.direct_attack) {
                    switch (NUMBER(TARGET)) {
                        DAMAGE_EFFECT_CASES
                        has_effect = 1;
                        break;
                    }
                    if (SIDE(OPPONENT(player)).defense_position &&
                        (u32)SIDE(player).battle_value < (u32)SIDE(OPPONENT(player)).battle_value) {
                        s32 destroys = 0;
                        u8 at = LOCATION_NONE;
                        if (FindCardInZones(CARD_CONTINUOUS_DESTRUCTION_PUNCH, LOCATION_NONE,
                                            PLAYER_MASK(OPPONENT(player)), ZONE_MASK_SPELL_TRAP,
                                            STATE_FACE_UP | STATE_ATTACK | STATE_IN_EFFECT, 1, &at) > 0 &&
                            at != LOCATION_NONE) {
                            destroys = 1;
                            QueueShowSummonFromHand(player, at);
                        }
                        if (NUMBER(TARGET) == CARD_TWO_THOUSAND_NEEDLES) {
                            destroys = 1;
                            QueueShowSummonFromHand(player, TARGET);
                        }
                        if (destroys) DestroyCard(player, ATTACKER, LOCATION_NONE);
                    }
                    if (has_effect)
                        TriggerCardEffectEventAtLocation(
                            EFFECT_TRIGGER(OPPONENT(player), CARD_EFFECT_EVENT_BATTLE_DAMAGE, ORIGIN_MONSTER,
                                           TARGET),
                            HALVES((u16)SIDE(player).damage, HALFWORD(TARGET, ATTACKER)));
                    else
                        TriggerCardEffectEvent(player, CARD_EFFECT_EVENT_BATTLE_DAMAGE,
                                               HALVES((u16)SIDE(player).damage, HALFWORD(TARGET, ATTACKER)));
                }
            }
            BattleState.substep++;
            return 0;
        case 1:
            if (SIDE(OPPONENT(player)).damage && NUMBER(ATTACKER) != CARD_GRAVEKEEPERS_VASSAL)
                for (i = 0; i < Duelist[OPPONENT(player)].hand_count; i++) {
                    u8 location = Duelist[OPPONENT(player)].hand[i];
                    switch (card_number_to_id[LOCATION_U8_CARD(location).card])
                    case CARD_KURIBOH:
                        if (CanPayLifePoints(OPPONENT(player), location, 0)) {
                            BattleState.substep = 10;
                            return 0;
                        }
                }
            BattleState.substep++;
            return 0;
        case 2:
            if (SIDE(OPPONENT(player)).damage) {
                s32 has_effect = 0;
                if (!BattleState.direct_attack) {
                    switch (NUMBER(TARGET)) {
                        case CARD_AMAZONESS_SWORDS_WOMAN:
                            QueueShowSummonFromHand(player, TARGET);
                            InflictBattleDamage(player, SIDE(OPPONENT(player)).damage, ATTACKER, TARGET);
                            END_IF_BEATEN(player, OPPONENT(player))
                            break;
                        case CARD_AMAZONESS_FIGHTER:
                        case CARD_MONK_FIGHTER:
                            QueueShowSummonFromHand(player, TARGET);
                            break;
                        case CARD_RELINQUISHED:
                            if (GetLinkedSpellTrap(TARGET) != LOCATION_NONE) {
                                InflictBattleDamage(OPPONENT(player), SIDE(OPPONENT(player)).damage, ATTACKER,
                                                    TARGET);
                                InflictBattleDamage(player, SIDE(OPPONENT(player)).damage, ATTACKER, TARGET);
                                END_IF_BEATEN(OPPONENT(player), OPPONENT(player))
                                END_IF_BEATEN(player, OPPONENT(player))
                            } else {
                                InflictBattleDamage(OPPONENT(player), SIDE(OPPONENT(player)).damage, ATTACKER,
                                                    TARGET);
                                END_IF_BEATEN(OPPONENT(player), OPPONENT(player))
                            }
                            break;
                        default:
                            InflictBattleDamage(OPPONENT(player), SIDE(OPPONENT(player)).damage, ATTACKER,
                                                TARGET);
                            END_IF_BEATEN(OPPONENT(player), OPPONENT(player))
                            break;
                    }
                } else {
                    InflictBattleDamage(OPPONENT(player), SIDE(OPPONENT(player)).damage, ATTACKER, -1);
                    END_IF_BEATEN(OPPONENT(player), OPPONENT(player))
                    if (CountCardInZones(CARD_DES_COUNTERBLOW, LOCATION_NONE, PLAYER_MASK_BOTH,
                                         ZONE_MASK_SPELL_TRAP, STATE_ACTIVE, 1)) {
                        for (i = 0; i < 5; i++) {
                            s32 at = GetCardLocationAtSlot(player, ZONE_SPELL_TRAP, i);
                            if (at != LOCATION_NONE)
                                if (NUMBER(at) == CARD_DES_COUNTERBLOW) {
                                    QueueShowSummonFromHand(player, at);
                                    break;
                                }
                        }
                        DestroyCard(OPPONENT(player), ATTACKER, LOCATION_NONE);
                    }
                    switch (NUMBER(ATTACKER)) {
                        case CARD_DECAYED_COMMANDER:
                            if (Duelist[OPPONENT(player)].hand_count) {
                                QueueShowSummonFromHand(player, ATTACKER);
                                RequestRandomDiscard(OPPONENT(player), 1, 1);
                            }
                            break;
                        case CARD_RAGING_FLAME_SPRITE:
                            QueueHighlightCard(player, ATTACKER);
                            QueueActionParam(PLAYER_ACTION(player, ACTION_INCREMENT_TURN_COUNTER), ATTACKER);
                            QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), ATTACKER);
                            break;
                    }
                }
                switch (NUMBER(ATTACKER)) {
                    DAMAGE_EFFECT_CASES
                    has_effect = 1;
                    break;
                    case CARD_GAIA_THE_DRAGON_CHAMPION:
                        if (!BattleState.direct_attack && LOCATION_CARD(TARGET).defense_position)
                            for (i = 5; i < 10; i++) {
                                u8 at = FIELD_CARD(player, i);
                                if (IS_CARD(at)) switch (card_number_to_id[LOCATION_U8_CARD(at).card])
                                    case CARD_SPIRAL_SPEAR_STRIKE:
                                        if (!TestCardFlagAt(at, CARD_FLAG_NEGATED))
                                            TriggerCardEffectEventAtLocation(
                                                EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_BATTLE_DAMAGE,
                                                               ORIGIN_FACE_UP, at),
                                                HALVES((u16)SIDE(OPPONENT(player)).damage,
                                                       HALFWORD(ATTACKER, TARGET)));
                            }
                        break;
                }
                if (has_effect)
                    TryTriggerCardEffect(
                        EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_BATTLE_DAMAGE, ORIGIN_MONSTER, ATTACKER),
                        HALVES((u16)SIDE(OPPONENT(player)).damage, HALFWORD(ATTACKER, TARGET)));
                else
                    TriggerCardEffectEvent(
                        OPPONENT(player), CARD_EFFECT_EVENT_BATTLE_DAMAGE,
                        HALVES((u16)SIDE(OPPONENT(player)).damage, HALFWORD(ATTACKER, TARGET)));
            }
            BattleState.substep++;
            return 0;
        case 3:
            CleanupCardActions();
            if (SIDE(OPPONENT(player)).destroyed) {
                SendCardToGraveyard(
                    TARGET, CARD_MOVE_BY(player & 1) | CARD_MOVE_IN_BATTLE | CARD_MOVE_DESTROYED, ATTACKER);
                Duelist[OPPONENT(player)].monsters_destroyed_in_battle++;
                if (NUMBER(ATTACKER) == CARD_VAMPIRE_ORCHIS &&
                    CountLinkedCardsNamed(ATTACKER, CARD_DES_DENDLE, 1, MASK_BIT(CARD_LINK_UNION)) &&
                    CanPlayerSpecialSummon(player) && CountEmptyFieldSlots(player))
                    SummonTokenAskPosition(player, player, TOKEN_WICKED_PLANT);
            }
            if (SIDE(player).destroyed) {
                SendCardToGraveyard(
                    ATTACKER, CARD_MOVE_BY(OPPONENT(player) & 1) | CARD_MOVE_IN_BATTLE | CARD_MOVE_DESTROYED,
                    TARGET);
                Duelist[player].monsters_destroyed_in_battle++;
                if (NUMBER(TARGET) == CARD_VAMPIRE_ORCHIS &&
                    CountLinkedCardsNamed(ATTACKER, CARD_DES_DENDLE, 1, MASK_BIT(CARD_LINK_UNION)) &&
                    CanPlayerSpecialSummon(player) && CountEmptyFieldSlots(player))
                    SummonTokenAskPosition(player, player, TOKEN_WICKED_PLANT);
            }
            ProcessCardActions();
            BattleState.substep++;
            return 0;
        case 10: /* Kuriboh? */
            if (player != 0) {
                char question[256];
                ReplaceStringInTemplate2(question, str_you_have_received_battle_damage_will_you,
                                         GetCardNameFromOrdId(CardIdToNumber(CARD_KURIBOH)));
                AskYesOrNoQuestion(question);
                BattleState.substep++;
            } else if (!SysState.duel_linked) {
                PromptState.answer = 1;
                BattleState.substep++;
            } else {
                QueueDuelCommandOneArg(DUEL_COMMAND_QUESTION, CardIdToNumber(CARD_KURIBOH));
                DuelEngine.question_answered = 0;
            }
            BattleState.substep++;
            return 0;
        case 11:
            if (DuelEngine.question_answered) {
                PromptState.answer = DuelEngine.question_answer;
                BattleState.substep++;
            }
            return 0;
        case 12:
            if (PromptState.answer)
                for (i = 0; i < Duelist[OPPONENT(player)].hand_count; i++) {
                    u8 location = Duelist[OPPONENT(player)].hand[i];
                    switch (card_number_to_id[LOCATION_U8_CARD(location).card])
                    case CARD_KURIBOH:
                        if (CanPayLifePoints(OPPONENT(player), location, 0)) {
                            QueueShowSummonFromHand(OPPONENT(player), location);
                            MoveCardToGraveyard(player, location, 0);
                            SIDE(OPPONENT(player)).damage = 0;
                            BattleState.substep = 2;
                            PayForChainEnergy(OPPONENT(player));
                            return 0;
                        }
                }
            BattleState.substep = 2;
            return 0;
    }
    CleanupCardActions();
    switch (NUMBER(ATTACKER)) {
        case CARD_DIMENSIONAL_WARRIOR:
        case CARD_D_D_WARRIOR_LADY:
        case CARD_HARPIE_LADY_3:
            if (BattleState.direct_attack) goto end;
            TriggerCardEffectEventAtLocation(
                EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_DAMAGE_STEP, ORIGIN_MONSTER, ATTACKER),
                HALVES(ATTACKER, TARGET));
            break;
        case CARD_INJECTION_FAIRY_LILY:
            if (TestCardFlagAt(ATTACKER, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), ATTACKER,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
        case CARD_8_CLAWS_SCORPION:
            if (TestCardFlagAt(ATTACKER, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                QueueActionParams(PLAYER_ACTION(player, ACTION_CLEAR_CARD_FLAG), ATTACKER,
                                  CARD_FLAG_ONCE_PER_TURN_EFFECT);
            break;
        case CARD_SLATE_WARRIOR:
        case CARD_ORD_5044:
            if (SIDE(player).destroyed)
                TriggerCardEffectEventAtLocation(
                    EFFECT_TRIGGER(player, CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD, ORIGIN_GRAVEYARD, ATTACKER),
                    HALVES(LocationAndZone(TARGET, LOCATION_CARD(TARGET).zone),
                           LocationAndZone(ATTACKER, LOCATION_CARD(ATTACKER).zone)));
            break;
        case CARD_MYSTICAL_BEAST_SERKET:
            if (!SIDE(player).destroyed && SIDE(OPPONENT(player)).destroyed) {
                QueueHighlightCard(player, ATTACKER);
                QueueLinkCardOrZone(player, ATTACKER, ATTACKER, CARD_LINK_SERKET_GAIN);
                QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), ATTACKER);
            }
            break;
        case CARD_ZOMBYRA_THE_DARK:
            if (!SIDE(player).destroyed && SIDE(OPPONENT(player)).destroyed) {
                QueueHighlightCard(player, ATTACKER);
                QueueLinkCardOrZone(player, ATTACKER, ATTACKER, CARD_LINK_ZOMBYRA_LOSS);
                QueueActionParam(PLAYER_ACTION(player, ACTION_REFRESH_SELECTED_CARD), ATTACKER);
            }
            break;
        case CARD_KANGAROO_CHAMP:
            if (BattleState.direct_attack) goto end;
            if (!LOCATION_CARD(TARGET).defense_position) {
                QueueShowSummonFromHand(player, ATTACKER);
                ChangeBattlePosition(player, TARGET, 0, 0);
            }
            break;
    }
    if (!BattleState.direct_attack) {
        switch (NUMBER(TARGET)) {
            case CARD_INJECTION_FAIRY_LILY:
                if (TestCardFlagAt(TARGET, CARD_FLAG_ONCE_PER_TURN_EFFECT))
                    QueueActionParams(PLAYER_ACTION(OPPONENT(player), ACTION_CLEAR_CARD_FLAG), TARGET,
                                      CARD_FLAG_ONCE_PER_TURN_EFFECT);
                break;
            case CARD_DIMENSIONAL_WARRIOR:
            case CARD_D_D_WARRIOR_LADY:
            case CARD_HARPIE_LADY_3:
                TriggerCardEffectEventAtLocation(
                    EFFECT_TRIGGER(OPPONENT(player), CARD_EFFECT_EVENT_DAMAGE_STEP, ORIGIN_MONSTER, TARGET),
                    HALVES(ATTACKER, TARGET));
                break;
            case CARD_REFLECT_BOUNDER:
                if (!LOCATION_CARD(TARGET).defense_position) {
                    QueueHighlightCard(OPPONENT(player), TARGET);
                    switch (PLACE_ZONE(LOCATION_CARD(TARGET).zone)) {
                        case ZONE_MONSTER:
                        case ZONE_NONE:
                            SendCardToGraveyard(TARGET,
                                                CARD_MOVE_BY(OPPONENT(player) & 1) | CARD_MOVE_DESTROYED |
                                                    CARD_DESTINATION_GRAVEYARD,
                                                TARGET);
                    }
                }
                break;
            case CARD_WALL_OF_ILLUSION:
            case CARD_KELBEK:
                TriggerCardEffectEventAtLocation(
                    EFFECT_TRIGGER(OPPONENT(player), CARD_EFFECT_EVENT_DAMAGE_STEP, ORIGIN_MONSTER, TARGET),
                    HALVES(ATTACKER, TARGET));
                break;
            case CARD_SLATE_WARRIOR:
            case CARD_ORD_5044:
                if (SIDE(OPPONENT(player)).destroyed)
                    TriggerCardEffectEventAtLocation(
                        EFFECT_TRIGGER(OPPONENT(player), CARD_EFFECT_EVENT_SENT_TO_GRAVEYARD,
                                       ORIGIN_GRAVEYARD, TARGET),
                        HALVES(LocationAndZone(ATTACKER, LOCATION_CARD(TARGET).zone),
                               LocationAndZone(TARGET, LOCATION_CARD(ATTACKER).zone)));
                break;
            case CARD_MYSTICAL_BEAST_SERKET:
                if (!SIDE(OPPONENT(player)).destroyed && SIDE(player).destroyed) {
                    QueueHighlightCard(OPPONENT(player), TARGET);
                    QueueLinkCardOrZone(OPPONENT(player), TARGET, TARGET, CARD_LINK_SERKET_GAIN);
                    QueueActionParam(PLAYER_ACTION(OPPONENT(player), ACTION_REFRESH_SELECTED_CARD), TARGET);
                }
                break;
            case CARD_ZOMBYRA_THE_DARK:
                if (!SIDE(OPPONENT(player)).destroyed && SIDE(player).destroyed) {
                    QueueHighlightCard(OPPONENT(player), TARGET);
                    QueueLinkCardOrZone(OPPONENT(player), TARGET, TARGET, CARD_LINK_ZOMBYRA_LOSS);
                    QueueActionParam(PLAYER_ACTION(OPPONENT(player), ACTION_REFRESH_SELECTED_CARD), TARGET);
                }
                break;
            case CARD_KANGAROO_CHAMP:
                if (!LOCATION_CARD(ATTACKER).defense_position) {
                    QueueShowSummonFromHand(player, TARGET);
                    ChangeBattlePosition(OPPONENT(player), ATTACKER, 0, 0);
                }
                break;
        }
    }
end:
    ProcessCardActions();
    return 1;
}
